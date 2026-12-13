import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第二十四条（节选）　风景区应当坚持绿色低碳循环发展,倡导绿色出行,推广使用清洁能源和环保型交通工具。
义务限定核对·原则要求
-/
def check_c9b5e131215f_24 : Rule :=
  ⟨"风景区应当", .principle, "坚持绿色低碳循环发展,倡导绿色出行,推广使用清洁能源和环保型交通工具"⟩
theorem rule_c9b5e131215f_24 (e : Evidence) :
    (review check_c9b5e131215f_24 e = .matched ↔
      e.scope check_c9b5e131215f_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_c9b5e131215f_24.conduct = .yes ∧ e.qualification check_c9b5e131215f_24.aspect check_c9b5e131215f_24.conduct = .yes) ∧
    (review check_c9b5e131215f_24 e = .wrongQualification ↔
      e.scope check_c9b5e131215f_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_c9b5e131215f_24.conduct = .yes ∧ e.qualification check_c9b5e131215f_24.aspect check_c9b5e131215f_24.conduct = .no) :=
  outcomes check_c9b5e131215f_24 e
example : tests check_c9b5e131215f_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第二十一条（节选）　业主委员会委员应当由物业管理区域内具有完全民事行为能力、遵守法律法规、热心公益、责任心强、具有一定组织能力的自然人业主或者单位业主授权的自然人代表担任。
义务限定核对·实施方
-/
def check_74c4a0b62f43_21 : Rule :=
  ⟨"业主委员会委员应当", .executor, "由物业管理区域内具有完全民事行为能力、遵守法律法规、热心公益、责任心强、具有一定组织能力的自然人业主或者单位业主授权的自然人代表担任"⟩
theorem rule_74c4a0b62f43_21 (e : Evidence) :
    (review check_74c4a0b62f43_21 e = .matched ↔
      e.scope check_74c4a0b62f43_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_74c4a0b62f43_21.conduct = .yes ∧ e.qualification check_74c4a0b62f43_21.aspect check_74c4a0b62f43_21.conduct = .yes) ∧
    (review check_74c4a0b62f43_21 e = .wrongQualification ↔
      e.scope check_74c4a0b62f43_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_74c4a0b62f43_21.conduct = .yes ∧ e.qualification check_74c4a0b62f43_21.aspect check_74c4a0b62f43_21.conduct = .no) :=
  outcomes check_74c4a0b62f43_21 e
example : tests check_74c4a0b62f43_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第三十二条（节选）　网格化服务管理具体事项的上报、受理、流转、办理、反馈和核查等流程应当通过网格化服务管理信息平台运作,形成工作闭环。
义务限定核对·行为方式
-/
def check_17ccaf099dbb_32 : Rule :=
  ⟨"网格化服务管理具体事项的上报、受理、流转、办理、反馈和核查等流程应当", .means, "通过网格化服务管理信息平台运作,形成工作闭环"⟩
theorem rule_17ccaf099dbb_32 (e : Evidence) :
    (review check_17ccaf099dbb_32 e = .matched ↔
      e.scope check_17ccaf099dbb_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_17ccaf099dbb_32.conduct = .yes ∧ e.qualification check_17ccaf099dbb_32.aspect check_17ccaf099dbb_32.conduct = .yes) ∧
    (review check_17ccaf099dbb_32 e = .wrongQualification ↔
      e.scope check_17ccaf099dbb_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_17ccaf099dbb_32.conduct = .yes ∧ e.qualification check_17ccaf099dbb_32.aspect check_17ccaf099dbb_32.conduct = .no) :=
  outcomes check_17ccaf099dbb_32 e
example : tests check_17ccaf099dbb_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
