import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第二十一条（节选）　超过农村公路限载、限高、限宽、限长标准的车辆，不得在有限定标准的农村公路上行驶。
直接禁止行为
-/
def check_be816bd445be_21 : Rule := ⟨.direct, "超过农村公路限载、限高、限宽、限长标准的车辆，", "", "在有限定标准的农村公路上行驶"⟩
theorem rule_be816bd445be_21 (e : Evidence) :
    review check_be816bd445be_21 e = .conflict ↔ conflictFacts check_be816bd445be_21 e :=
  conflict_iff check_be816bd445be_21 e
example : tests check_be816bd445be_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第二十六条（节选）　禁止在凤凰山公园内进行开垦、采矿、采石、挖沙、采土或者新建、改建、扩建坟墓等破坏景观、植被、地形地貌以及损害生态系统完整性的活动。
直接禁止行为
-/
def check_7f17e2c29315_26 : Rule := ⟨.direct, "", "", "在凤凰山公园内进行开垦、采矿、采石、挖沙、采土或者新建、改建、扩建坟墓等破坏景观、植被、地形地貌以及损害生态系统完整性的活动"⟩
theorem rule_7f17e2c29315_26 (e : Evidence) :
    review check_7f17e2c29315_26 e = .conflict ↔ conflictFacts check_7f17e2c29315_26 e :=
  conflict_iff check_7f17e2c29315_26 e
example : tests check_7f17e2c29315_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第三十条（节选）　12时至14时30分、22时至次日8时，禁止使用大音量音响、抽打陀螺、甩响鞭、喊山（练声）等方式开展文化娱乐和体育健身活动。
直接禁止行为
-/
def check_7f17e2c29315_30 : Rule := ⟨.direct, "12时至14时30分、22时至次日8时，", "", "使用大音量音响、抽打陀螺、甩响鞭、喊山（练声）等方式开展文化娱乐和体育健身活动"⟩
theorem rule_7f17e2c29315_30 (e : Evidence) :
    review check_7f17e2c29315_30 e = .conflict ↔ conflictFacts check_7f17e2c29315_30 e :=
  conflict_iff check_7f17e2c29315_30 e
example : tests check_7f17e2c29315_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第十六条（节选）　禁止制作、发布、传播宣扬暴饮暴食、量大多吃等浪费食品的节目或者音视频信息。
直接禁止行为
-/
def check_ae4a7c487d4c_16 : Rule := ⟨.direct, "", "", "制作、发布、传播宣扬暴饮暴食、量大多吃等浪费食品的节目或者音视频信息"⟩
theorem rule_ae4a7c487d4c_16 (e : Evidence) :
    review check_ae4a7c487d4c_16 e = .conflict ↔ conflictFacts check_ae4a7c487d4c_16 e :=
  conflict_iff check_ae4a7c487d4c_16 e
example : tests check_ae4a7c487d4c_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第二十七条（节选）　不得歧视、谩骂、侮辱、虐待、遗弃老年人或者以其他方式侵害老年人合法权益；
直接禁止行为
-/
def check_512b1c21eed5_27 : Rule := ⟨.direct, "", "", "歧视、谩骂、侮辱、虐待、遗弃老年人或者以其他方式侵害老年人合法权益"⟩
theorem rule_512b1c21eed5_27 (e : Evidence) :
    review check_512b1c21eed5_27 e = .conflict ↔ conflictFacts check_512b1c21eed5_27 e :=
  conflict_iff check_512b1c21eed5_27 e
example : tests check_512b1c21eed5_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第十三条（节选）　海龙屯保护范围内禁止新建与海龙屯保护、展示无关的建筑物、构筑物；
直接禁止行为
-/
def check_8fba0bbacc4f_13 : Rule := ⟨.direct, "海龙屯保护范围内", "", "新建与海龙屯保护、展示无关的建筑物、构筑物"⟩
theorem rule_8fba0bbacc4f_13 (e : Evidence) :
    review check_8fba0bbacc4f_13 e = .conflict ↔ conflictFacts check_8fba0bbacc4f_13 e :=
  conflict_iff check_8fba0bbacc4f_13 e
example : tests check_8fba0bbacc4f_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第二十七条（节选）　海龙屯保护区域内推广使用电能、风能、太阳能等清洁能源，不得开设工业项目和建设排放粉尘、烟尘、二氧化硫、氮氧化物等大气污染物的设施。
直接禁止行为
-/
def check_8fba0bbacc4f_27 : Rule := ⟨.direct, "海龙屯保护区域内推广使用电能、风能、太阳能等清洁能源，", "", "开设工业项目和建设排放粉尘、烟尘、二氧化硫、氮氧化物等大气污染物的设施"⟩
theorem rule_8fba0bbacc4f_27 (e : Evidence) :
    review check_8fba0bbacc4f_27 e = .conflict ↔ conflictFacts check_8fba0bbacc4f_27 e :=
  conflict_iff check_8fba0bbacc4f_27 e
example : tests check_8fba0bbacc4f_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第四十七条（节选）　禁止船舶向湘江水体排放、弃置船舶污染物和废弃物；
直接禁止行为
-/
def check_1c72648fcff6_47 : Rule := ⟨.direct, "", "", "船舶向湘江水体排放、弃置船舶污染物和废弃物"⟩
theorem rule_1c72648fcff6_47 (e : Evidence) :
    review check_1c72648fcff6_47 e = .conflict ↔ conflictFacts check_1c72648fcff6_47 e :=
  conflict_iff check_1c72648fcff6_47 e
example : tests check_1c72648fcff6_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第五十一条（节选）　禁止在湘江沿岸设置不符合国家产业政策、环境保护要求的建设项目。
直接禁止行为
-/
def check_1c72648fcff6_51 : Rule := ⟨.direct, "", "", "在湘江沿岸设置不符合国家产业政策、环境保护要求的建设项目"⟩
theorem rule_1c72648fcff6_51 (e : Evidence) :
    review check_1c72648fcff6_51 e = .conflict ↔ conflictFacts check_1c72648fcff6_51 e :=
  conflict_iff check_1c72648fcff6_51 e
example : tests check_1c72648fcff6_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
