import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第十四条（节选）　建设单位与前期物业服务企业办理物业承接验收应当提前通知县市人民政府房地产行政主管部门，街道办事处或者乡镇人民政府应当派人到场监督。
同句分段核对义务与义务
-/
def check_7544b42e8e33_14 : Rule :=
  ⟨⟨"建设单位与前期物业服务企业办理物业承接验收", .duty, "提前通知县市人民政府房地产行政主管部门"⟩, ⟨"街道办事处或者乡镇人民政府", .duty, "派人到场监督"⟩⟩
theorem rule_7544b42e8e33_14 (a b : Evidence) :
    review check_7544b42e8e33_14 a b =
      (interpret check_7544b42e8e33_14.first.mode .yes, interpret check_7544b42e8e33_14.second.mode .yes) ↔
      (a.applies check_7544b42e8e33_14.first = .yes ∧ a.occurrence check_7544b42e8e33_14.first = .yes) ∧
      (b.applies check_7544b42e8e33_14.second = .yes ∧ b.occurrence check_7544b42e8e33_14.second = .yes) :=
  review_iff check_7544b42e8e33_14 a b
example : tests check_7544b42e8e33_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第三十六条（节选）　市人民政府应当对犬只交易市场进行规划，选址应当远离人员密集地区。
同句分段核对义务与义务
-/
def check_abde26052107_36 : Rule :=
  ⟨⟨"市人民政府", .duty, "对犬只交易市场进行规划"⟩, ⟨"选址", .duty, "远离人员密集地区"⟩⟩
theorem rule_abde26052107_36 (a b : Evidence) :
    review check_abde26052107_36 a b =
      (interpret check_abde26052107_36.first.mode .yes, interpret check_abde26052107_36.second.mode .yes) ↔
      (a.applies check_abde26052107_36.first = .yes ∧ a.occurrence check_abde26052107_36.first = .yes) ∧
      (b.applies check_abde26052107_36.second = .yes ∧ b.occurrence check_abde26052107_36.second = .yes) :=
  review_iff check_abde26052107_36 a b
example : tests check_abde26052107_36 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
