import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第二十六条（节选）　单位和个人不得擅自移植树木，
擅自行为禁止核对
-/
def check_71781dd3b785_26 : Rule :=
  ⟨"单位和个人不得擅自", "", none, true, "移植树木"⟩
theorem rule_71781dd3b785_26 (e : Evidence) :
    review check_71781dd3b785_26 e = .triggered ↔ triggered check_71781dd3b785_26 e :=
  triggered_iff check_71781dd3b785_26 e
example : tests check_71781dd3b785_26 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第十八条（节选）　土地经营权流转收益归承包方所有，任何组织和个人不得擅自截留、扣缴。
擅自行为禁止核对
-/
def check_f9e96bf302b1_18 : Rule :=
  ⟨"土地经营权流转收益归承包方所有，任何组织和个人不得擅自", "", none, true, "截留、扣缴"⟩
theorem rule_f9e96bf302b1_18 (e : Evidence) :
    review check_f9e96bf302b1_18 e = .triggered ↔ triggered check_f9e96bf302b1_18 e :=
  triggered_iff check_f9e96bf302b1_18 e
example : tests check_f9e96bf302b1_18 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第十二条（节选）　取得无线电频率使用许可的单位和个人，不得擅自出租、转让无线电频率，
擅自行为禁止核对
-/
def check_7b73e7fdc556_12 : Rule :=
  ⟨"取得无线电频率使用许可的单位和个人，不得擅自", "", none, true, "出租、转让无线电频率"⟩
theorem rule_7b73e7fdc556_12 (e : Evidence) :
    review check_7b73e7fdc556_12 e = .triggered ↔ triggered check_7b73e7fdc556_12 e :=
  triggered_iff check_7b73e7fdc556_12 e
example : tests check_7b73e7fdc556_12 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第三十三条（节选）　档案的公布由档案形成单位和保管单位按照国家有关规定办理，其他组织和个人不得擅自公布档案。
擅自行为禁止核对
-/
def check_39788490fa08_33 : Rule :=
  ⟨"档案的公布由档案形成单位和保管单位按照国家有关规定办理，其他组织和个人不得擅自", "", none, true, "公布档案"⟩
theorem rule_39788490fa08_33 (e : Evidence) :
    review check_39788490fa08_33 e = .triggered ↔ triggered check_39788490fa08_33 e :=
  triggered_iff check_39788490fa08_33 e
example : tests check_39788490fa08_33 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第二十二条（节选）　湿地范围内已有的交通、通信、能源管道、输电线路、水利等基础设施，按照相关法律法规规定进行管理、运行和维护，不得擅自扩大规模与范围。
擅自行为禁止核对
-/
def check_ec8e9484c4d5_22 : Rule :=
  ⟨"湿地范围内已有的交通、通信、能源管道、输电线路、水利等基础设施，按照相关法律法规规定进行管理、运行和维护，不得擅自", "", none, true, "扩大规模与范围"⟩
theorem rule_ec8e9484c4d5_22 (e : Evidence) :
    review check_ec8e9484c4d5_22 e = .triggered ↔ triggered check_ec8e9484c4d5_22 e :=
  triggered_iff check_ec8e9484c4d5_22 e
example : tests check_ec8e9484c4d5_22 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
