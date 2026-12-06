CREATE TABLE reward(
    reward_id INTEGER NOT NULL,
    Name TEXT NOT NULL,
    PRIMARY KEY(reward_id)
);

CREATE TABLE reward_transaction(
    order_id INTEGER NOT NULL,
    reward_id INTEGER NOT NULL,
    PRIMARY KEY(order_id,reward_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (reward_id) REFERENCES reward(reward_id)
);



