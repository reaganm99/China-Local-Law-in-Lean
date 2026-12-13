import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第二十四条（节选）　转包生产资料和转让承包合同均须经发包方同意，并且不得擅自改变承包合同的内容。
擅自行为禁止核对
-/
def check_4d9ebb1a4ac5_24 : Rule :=
  ⟨"转包生产资料和转让承包合同均须经发包方同意，并且不得擅自", "", none, true, "改变承包合同的内容"⟩
theorem rule_4d9ebb1a4ac5_24 (e : Evidence) :
    review check_4d9ebb1a4ac5_24 e = .triggered ↔ triggered check_4d9ebb1a4ac5_24 e :=
  triggered_iff check_4d9ebb1a4ac5_24 e
example : tests check_4d9ebb1a4ac5_24 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第二十三条（节选）　未经劳动者同意，变更后的劳动合同期限不得短于原劳动合同尚未履行的期限，
明示同意或批准门槛核对
-/
def check_3d8c3a79e706_23 : Rule :=
  ⟨"未经劳动者同意，变更后的劳动合同期限不得", "劳动者", (some .consent), false, "短于原劳动合同尚未履行的期限"⟩
theorem rule_3d8c3a79e706_23 (e : Evidence) :
    review check_3d8c3a79e706_23 e = .triggered ↔ triggered check_3d8c3a79e706_23 e :=
  triggered_iff check_3d8c3a79e706_23 e
example : tests check_3d8c3a79e706_23 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第十条（节选）　地方铁路规划经批准后不得擅自改变。
擅自行为禁止核对
-/
def check_3e23d8a78fae_10 : Rule :=
  ⟨"地方铁路规划经批准后不得擅自", "", none, true, "改变"⟩
theorem rule_3e23d8a78fae_10 (e : Evidence) :
    review check_3e23d8a78fae_10 e = .triggered ↔ triggered check_3e23d8a78fae_10 e :=
  triggered_iff check_3e23d8a78fae_10 e
example : tests check_3e23d8a78fae_10 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第八十四条（节选）　物业服务合同终止前，原物业服务人不得擅自退出物业管理区域，
擅自行为禁止核对
-/
def check_98bb4f2a7df6_84 : Rule :=
  ⟨"物业服务合同终止前，原物业服务人不得擅自", "", none, true, "退出物业管理区域"⟩
theorem rule_98bb4f2a7df6_84 (e : Evidence) :
    review check_98bb4f2a7df6_84 e = .triggered ↔ triggered check_98bb4f2a7df6_84 e :=
  triggered_iff check_98bb4f2a7df6_84 e
example : tests check_98bb4f2a7df6_84 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第十七条（节选）　申报登记后的矿产资源储量，非经法定程序，任何单位和个人不得擅自更改或注销。
擅自行为禁止核对
-/
def check_958672ca2485_17 : Rule :=
  ⟨"申报登记后的矿产资源储量，非经法定程序，任何单位和个人不得擅自", "", none, true, "更改或注销"⟩
theorem rule_958672ca2485_17 (e : Evidence) :
    review check_958672ca2485_17 e = .triggered ↔ triggered check_958672ca2485_17 e :=
  triggered_iff check_958672ca2485_17 e
example : tests check_958672ca2485_17 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第四十三条（节选）　任何组织和个人不得擅自开垦、蚕食林地、草地和湿地，
擅自行为禁止核对
-/
def check_39b7b0810824_43 : Rule :=
  ⟨"任何组织和个人不得擅自", "", none, true, "开垦、蚕食林地、草地和湿地"⟩
theorem rule_39b7b0810824_43 (e : Evidence) :
    review check_39b7b0810824_43 e = .triggered ↔ triggered check_39b7b0810824_43 e :=
  triggered_iff check_39b7b0810824_43 e
example : tests check_39b7b0810824_43 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
