import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第二十九条（节选）　自治州、县（市）人民政府住房和城乡建设行政主管部门应当建立健全供热监督管理制度，
正向行为及其限定核对
-/
def check_81004d15fdac_29 : Rule :=
  ⟨"自治州、县（市）人民政府住房和城乡建设行政主管部门", .duty, none, "建立健全", "供热监督管理制度"⟩
theorem rule_81004d15fdac_29 (e : Evidence) :
    review check_81004d15fdac_29 e = .fulfilled ∨ review check_81004d15fdac_29 e = .exercised ∨
      review check_81004d15fdac_29 e = .prohibited ↔ occurred check_81004d15fdac_29 e :=
  event_iff check_81004d15fdac_29 e
example : tests check_81004d15fdac_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第十条（节选）　公民、法人和其他组织可以依法开展黄河文化资源的考察、收集与研究活动，
可选行为及其限定核对
-/
def check_0ad06c494d1c_10 : Rule :=
  ⟨"公民、法人和其他组织", .option, (some "依法"), "开展", "黄河文化资源的考察、收集与研究活动"⟩
theorem rule_0ad06c494d1c_10 (e : Evidence) :
    review check_0ad06c494d1c_10 e = .fulfilled ∨ review check_0ad06c494d1c_10 e = .exercised ∨
      review check_0ad06c494d1c_10 e = .prohibited ↔ occurred check_0ad06c494d1c_10 e :=
  event_iff check_0ad06c494d1c_10 e
example : tests check_0ad06c494d1c_10 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

end LocalLaw.Supplement
