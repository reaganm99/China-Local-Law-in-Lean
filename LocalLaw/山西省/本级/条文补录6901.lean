import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第十一条（节选）　经依法批准的国土空间规划，任何单位和个人不得擅自修改。
擅自行为禁止核对
-/
def check_d2a70db78af1_11 : Rule :=
  ⟨"经依法批准的国土空间规划，任何单位和个人不得擅自", "", none, true, "修改"⟩
theorem rule_d2a70db78af1_11 (e : Evidence) :
    review check_d2a70db78af1_11 e = .triggered ↔ triggered check_d2a70db78af1_11 e :=
  triggered_iff check_d2a70db78af1_11 e
example : tests check_d2a70db78af1_11 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第二十五条（节选）　任何单位和个人不得擅自使用无线电频率，
擅自行为禁止核对
-/
def check_86d81edf253f_25 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "使用无线电频率"⟩
theorem rule_86d81edf253f_25 (e : Evidence) :
    review check_86d81edf253f_25 e = .triggered ↔ triggered check_86d81edf253f_25 e :=
  triggered_iff check_86d81edf253f_25 e
example : tests check_86d81edf253f_25 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第四十九条（节选）　村民委员会成员在任期内未经村民会议同意，任何组织和个人不得撤销和停止其职务。
明示同意或批准门槛核对
-/
def check_f0dd1ae32a6b_49 : Rule :=
  ⟨"村民委员会成员在任期内未经村民会议同意，任何组织和个人不得", "村民会议", (some .consent), false, "撤销和停止其职务"⟩
theorem rule_f0dd1ae32a6b_49 (e : Evidence) :
    review check_f0dd1ae32a6b_49 e = .triggered ↔ triggered check_f0dd1ae32a6b_49 e :=
  triggered_iff check_f0dd1ae32a6b_49 e
example : tests check_f0dd1ae32a6b_49 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第八条（节选）　森林公园规划范围内的森林、林木、林地、土地、寺庙、文物、历史文化遗产等，产权和隶属关系明确的，其产权和隶属关系不变，其用途不得擅自改变。
擅自行为禁止核对
-/
def check_11f5a6be7026_8 : Rule :=
  ⟨"森林公园规划范围内的森林、林木、林地、土地、寺庙、文物、历史文化遗产等，产权和隶属关系明确的，其产权和隶属关系不变，其用途不得擅自", "", none, true, "改变"⟩
theorem rule_11f5a6be7026_8 (e : Evidence) :
    review check_11f5a6be7026_8 e = .triggered ↔ triggered check_11f5a6be7026_8 e :=
  triggered_iff check_11f5a6be7026_8 e
example : tests check_11f5a6be7026_8 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
