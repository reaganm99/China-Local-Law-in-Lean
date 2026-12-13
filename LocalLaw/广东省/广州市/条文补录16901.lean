import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第十五条（节选）　申请养犬登记的，申请人应当按照下列规定到居所所在地的公安派出所办理：（一）单位申请养犬的，持单位主体资格证明、单位法定代表人身份证明、犬只免疫证明、犬只数量清单以及符合本条例第十三条规定条件的相关证明；（二）个人申请养犬的，携带犬只并持养犬人身份证明、犬只免疫证明以及符合本条例第十四条规定条件的相关证明。
按共同前提逐项核对前两项归属
-/
def check_c559b71113f0_15 : Rule :=
  ⟨"申请养犬登记的，申请人应当按照下列规定到居所所在地的公安派出所办理", .member, "单位申请养犬的，持单位主体资格证明、单位法定代表人身份证明、犬只免疫证明、犬只数量清单以及符合本条例第十三条规定条件的相关证明", "个人申请养犬的，携带犬只并持养犬人身份证明、犬只免疫证明以及符合本条例第十四条规定条件的相关证明"⟩
theorem rule_c559b71113f0_15 (e : Evidence) (i : Position) :
    review check_c559b71113f0_15 e i = .listed ↔
    e.applies check_c559b71113f0_15 i (words check_c559b71113f0_15 i) = .yes ∧
    e.fact check_c559b71113f0_15 i (words check_c559b71113f0_15 i) = .yes :=
  positive_iff check_c559b71113f0_15 e i
example : tests check_c559b71113f0_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第三十四条（节选）　养犬人应当妥善处置下列犬只；无法自行处置的，应当将犬只送到犬只留验场所，犬只留验场所不得拒绝接收：（一）放弃饲养的犬只；（二）超过规定数量的犬只；
按共同前提逐项核对前两项归属
-/
def check_c559b71113f0_34 : Rule :=
  ⟨"养犬人应当妥善处置下列犬只；无法自行处置的，应当将犬只送到犬只留验场所，犬只留验场所不得拒绝接收", .member, "放弃饲养的犬只", "超过规定数量的犬只"⟩
theorem rule_c559b71113f0_34 (e : Evidence) (i : Position) :
    review check_c559b71113f0_34 e i = .listed ↔
    e.applies check_c559b71113f0_34 i (words check_c559b71113f0_34 i) = .yes ∧
    e.fact check_c559b71113f0_34 i (words check_c559b71113f0_34 i) = .yes :=
  positive_iff check_c559b71113f0_34 e i
example : tests check_c559b71113f0_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第四十八条（节选）　有下列行为之一的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，由司法机关依法追究刑事责任：（一）违反本条例第二十一条第二款规定，伪造、变造或者买卖有关证件、牌照和标识，买卖或者使用伪造、变造的有关证件、牌照和标识的；（二）饲养犬只，因噪音等干扰他人正常生活的。
按共同前提逐项核对前两项归属
-/
def check_c559b71113f0_48 : Rule :=
  ⟨"有下列行为之一的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，由司法机关依法追究刑事责任", .member, "违反本条例第二十一条第二款规定，伪造、变造或者买卖有关证件、牌照和标识，买卖或者使用伪造、变造的有关证件、牌照和标识的", "饲养犬只，因噪音等干扰他人正常生活的"⟩
theorem rule_c559b71113f0_48 (e : Evidence) (i : Position) :
    review check_c559b71113f0_48 e i = .listed ↔
    e.applies check_c559b71113f0_48 i (words check_c559b71113f0_48 i) = .yes ∧
    e.fact check_c559b71113f0_48 i (words check_c559b71113f0_48 i) = .yes :=
  positive_iff check_c559b71113f0_48 e i
example : tests check_c559b71113f0_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第三十一条（节选）　在历史建筑核心保护范围内禁止下列活动：（一）在建筑物上刻划、涂污；（二）在建筑物内堆放易燃、易爆和腐蚀性的物品；
按共同前提逐项核对前两项归属
-/
def check_f9130055c8cc_31 : Rule :=
  ⟨"在历史建筑核心保护范围内禁止下列活动", .member, "在建筑物上刻划、涂污", "在建筑物内堆放易燃、易爆和腐蚀性的物品"⟩
theorem rule_f9130055c8cc_31 (e : Evidence) (i : Position) :
    review check_f9130055c8cc_31 e i = .listed ↔
    e.applies check_f9130055c8cc_31 i (words check_f9130055c8cc_31 i) = .yes ∧
    e.fact check_f9130055c8cc_31 i (words check_f9130055c8cc_31 i) = .yes :=
  positive_iff check_f9130055c8cc_31 e i
example : tests check_f9130055c8cc_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第二十一条（节选）　禁止下列影响城市轨道交通运营秩序的行为：（一）非法拦截列车、阻断运输；（二）擅自进入轨道、隧道、驾驶室或者其他禁入区域；
按共同前提逐项核对前两项归属
-/
def check_bd6d64d17615_21 : Rule :=
  ⟨"禁止下列影响城市轨道交通运营秩序的行为", .member, "非法拦截列车、阻断运输", "擅自进入轨道、隧道、驾驶室或者其他禁入区域"⟩
theorem rule_bd6d64d17615_21 (e : Evidence) (i : Position) :
    review check_bd6d64d17615_21 e i = .listed ↔
    e.applies check_bd6d64d17615_21 i (words check_bd6d64d17615_21 i) = .yes ∧
    e.fact check_bd6d64d17615_21 i (words check_bd6d64d17615_21 i) = .yes :=
  positive_iff check_bd6d64d17615_21 e i
example : tests check_bd6d64d17615_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第十五条（节选）　学校应当遵守下列规定，对危险化学品实行安全管理：（一）分类存放、专人管理、定期清点，并实行双人收发、双人记账、双人双锁、双人领取、双人使用制度；（二）建立危险化学品管理台账，记载危险化学品的购买、储存、使用和销毁等信息，并明确相关责任人；
按共同前提逐项核对前两项归属
-/
def check_ae4730b3c2da_15 : Rule :=
  ⟨"学校应当遵守下列规定，对危险化学品实行安全管理", .member, "分类存放、专人管理、定期清点，并实行双人收发、双人记账、双人双锁、双人领取、双人使用制度", "建立危险化学品管理台账，记载危险化学品的购买、储存、使用和销毁等信息，并明确相关责任人"⟩
theorem rule_ae4730b3c2da_15 (e : Evidence) (i : Position) :
    review check_ae4730b3c2da_15 e i = .listed ↔
    e.applies check_ae4730b3c2da_15 i (words check_ae4730b3c2da_15 i) = .yes ∧
    e.fact check_ae4730b3c2da_15 i (words check_ae4730b3c2da_15 i) = .yes :=
  positive_iff check_ae4730b3c2da_15 e i
example : tests check_ae4730b3c2da_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第五十条（节选）　水域环境卫生设施是指用于水域市容环境卫生管理和公共服务所需要的下列设施：（一）收集、转运、装卸水域垃圾、粪便的船舶、码头、浮趸；（二）岸线范围内的公厕、垃圾中转站、垃圾压缩站、环卫作业停靠点以及水面漂浮物拦截装置；
按共同前提逐项核对前两项归属
-/
def check_d3b001ac09d2_50 : Rule :=
  ⟨"水域环境卫生设施是指用于水域市容环境卫生管理和公共服务所需要的下列设施", .member, "收集、转运、装卸水域垃圾、粪便的船舶、码头、浮趸", "岸线范围内的公厕、垃圾中转站、垃圾压缩站、环卫作业停靠点以及水面漂浮物拦截装置"⟩
theorem rule_d3b001ac09d2_50 (e : Evidence) (i : Position) :
    review check_d3b001ac09d2_50 e i = .listed ↔
    e.applies check_d3b001ac09d2_50 i (words check_d3b001ac09d2_50 i) = .yes ∧
    e.fact check_d3b001ac09d2_50 i (words check_d3b001ac09d2_50 i) = .yes :=
  positive_iff check_d3b001ac09d2_50 e i
example : tests check_d3b001ac09d2_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第三十条（节选）　生猪产品批发者、屠宰厂（场）和市场开办者不得有下列扰乱市场秩序的行为：（一）相互串通、欺行霸市，迫使他人购买指定的生猪产品的；（二）代宰生猪或者出租市场摊位，以要求他人购买其指定的生猪产品为条件的；
按共同前提逐项核对前两项归属
-/
def check_03f283a6cda7_30 : Rule :=
  ⟨"生猪产品批发者、屠宰厂（场）和市场开办者不得有下列扰乱市场秩序的行为", .member, "相互串通、欺行霸市，迫使他人购买指定的生猪产品的", "代宰生猪或者出租市场摊位，以要求他人购买其指定的生猪产品为条件的"⟩
theorem rule_03f283a6cda7_30 (e : Evidence) (i : Position) :
    review check_03f283a6cda7_30 e i = .listed ↔
    e.applies check_03f283a6cda7_30 i (words check_03f283a6cda7_30 i) = .yes ∧
    e.fact check_03f283a6cda7_30 i (words check_03f283a6cda7_30 i) = .yes :=
  positive_iff check_03f283a6cda7_30 e i
example : tests check_03f283a6cda7_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
