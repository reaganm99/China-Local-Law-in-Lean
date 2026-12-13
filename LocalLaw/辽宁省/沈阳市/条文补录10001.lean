import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第十二条（节选）　施工总承包的，建筑工程主体结构的施工必须由总承包单位自行完成。
义务限定核对·实施方
-/
def check_8c80b917b285_12 : Rule :=
  ⟨"施工总承包的，建筑工程主体结构的施工必须", .executor, "由总承包单位自行完成"⟩
theorem rule_8c80b917b285_12 (e : Evidence) :
    (review check_8c80b917b285_12 e = .matched ↔
      e.scope check_8c80b917b285_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_8c80b917b285_12.conduct = .yes ∧ e.qualification check_8c80b917b285_12.aspect check_8c80b917b285_12.conduct = .yes) ∧
    (review check_8c80b917b285_12 e = .wrongQualification ↔
      e.scope check_8c80b917b285_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_8c80b917b285_12.conduct = .yes ∧ e.qualification check_8c80b917b285_12.aspect check_8c80b917b285_12.conduct = .no) :=
  outcomes check_8c80b917b285_12 e
example : tests check_8c80b917b285_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第十七条（节选）　政务部门之间的数据共享和业务协同应当通过共享平台进行。
义务限定核对·行为方式
-/
def check_b0fc2a046ba2_17 : Rule :=
  ⟨"政务部门之间的数据共享和业务协同应当", .means, "通过共享平台进行"⟩
theorem rule_b0fc2a046ba2_17 (e : Evidence) :
    (review check_b0fc2a046ba2_17 e = .matched ↔
      e.scope check_b0fc2a046ba2_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_b0fc2a046ba2_17.conduct = .yes ∧ e.qualification check_b0fc2a046ba2_17.aspect check_b0fc2a046ba2_17.conduct = .yes) ∧
    (review check_b0fc2a046ba2_17 e = .wrongQualification ↔
      e.scope check_b0fc2a046ba2_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_b0fc2a046ba2_17.conduct = .yes ∧ e.qualification check_b0fc2a046ba2_17.aspect check_b0fc2a046ba2_17.conduct = .no) :=
  outcomes check_b0fc2a046ba2_17 e
example : tests check_b0fc2a046ba2_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第十四条（节选）　采伐迹地应当在采伐的当年或者次年完成更新造林任务。
义务限定核对·时间地点或场合
-/
def check_ea5a2d1917e1_14 : Rule :=
  ⟨"采伐迹地应当", .occasion, "在采伐的当年或者次年完成更新造林任务"⟩
theorem rule_ea5a2d1917e1_14 (e : Evidence) :
    (review check_ea5a2d1917e1_14 e = .matched ↔
      e.scope check_ea5a2d1917e1_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_ea5a2d1917e1_14.conduct = .yes ∧ e.qualification check_ea5a2d1917e1_14.aspect check_ea5a2d1917e1_14.conduct = .yes) ∧
    (review check_ea5a2d1917e1_14 e = .wrongQualification ↔
      e.scope check_ea5a2d1917e1_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_ea5a2d1917e1_14.conduct = .yes ∧ e.qualification check_ea5a2d1917e1_14.aspect check_ea5a2d1917e1_14.conduct = .no) :=
  outcomes check_ea5a2d1917e1_14 e
example : tests check_ea5a2d1917e1_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第二十三条（节选）　燃气销售价格应当根据购气成本、经营成本和本市经济社会发展水平合理确定并适时调整。
义务限定核对·依据或标准
-/
def check_0c4013472330_23 : Rule :=
  ⟨"燃气销售价格应当", .basis, "根据购气成本、经营成本和本市经济社会发展水平合理确定并适时调整"⟩
theorem rule_0c4013472330_23 (e : Evidence) :
    (review check_0c4013472330_23 e = .matched ↔
      e.scope check_0c4013472330_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_0c4013472330_23.conduct = .yes ∧ e.qualification check_0c4013472330_23.aspect check_0c4013472330_23.conduct = .yes) ∧
    (review check_0c4013472330_23 e = .wrongQualification ↔
      e.scope check_0c4013472330_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_0c4013472330_23.conduct = .yes ∧ e.qualification check_0c4013472330_23.aspect check_0c4013472330_23.conduct = .no) :=
  outcomes check_0c4013472330_23 e
example : tests check_0c4013472330_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第二十一条（节选）　电梯的维护保养应当由电梯制造单位或者依法取得许可的安装、改造、修理单位进行。
义务限定核对·实施方
-/
def check_14b30ad9922a_21 : Rule :=
  ⟨"电梯的维护保养应当", .executor, "由电梯制造单位或者依法取得许可的安装、改造、修理单位进行"⟩
theorem rule_14b30ad9922a_21 (e : Evidence) :
    (review check_14b30ad9922a_21 e = .matched ↔
      e.scope check_14b30ad9922a_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_14b30ad9922a_21.conduct = .yes ∧ e.qualification check_14b30ad9922a_21.aspect check_14b30ad9922a_21.conduct = .yes) ∧
    (review check_14b30ad9922a_21 e = .wrongQualification ↔
      e.scope check_14b30ad9922a_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_14b30ad9922a_21.conduct = .yes ∧ e.qualification check_14b30ad9922a_21.aspect check_14b30ad9922a_21.conduct = .no) :=
  outcomes check_14b30ad9922a_21 e
example : tests check_14b30ad9922a_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第二十条（节选）　防雷装置检测，必须由具有相应防雷装置检测资质的专门机构进行。
义务限定核对·实施方
-/
def check_1a042d6476bf_20 : Rule :=
  ⟨"防雷装置检测，必须", .executor, "由具有相应防雷装置检测资质的专门机构进行"⟩
theorem rule_1a042d6476bf_20 (e : Evidence) :
    (review check_1a042d6476bf_20 e = .matched ↔
      e.scope check_1a042d6476bf_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_1a042d6476bf_20.conduct = .yes ∧ e.qualification check_1a042d6476bf_20.aspect check_1a042d6476bf_20.conduct = .yes) ∧
    (review check_1a042d6476bf_20 e = .wrongQualification ↔
      e.scope check_1a042d6476bf_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_1a042d6476bf_20.conduct = .yes ∧ e.qualification check_1a042d6476bf_20.aspect check_1a042d6476bf_20.conduct = .no) :=
  outcomes check_1a042d6476bf_20 e
example : tests check_1a042d6476bf_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第三十二条（节选）　集体合同监督小组应当将集体合同履行的情况每年至少向职工代表大会或者全体职工通报一次。
义务限定核对·处置对象
-/
def check_eb56fef7b0da_32 : Rule :=
  ⟨"集体合同监督小组应当", .subjectMatter, "将集体合同履行的情况每年至少向职工代表大会或者全体职工通报一次"⟩
theorem rule_eb56fef7b0da_32 (e : Evidence) :
    (review check_eb56fef7b0da_32 e = .matched ↔
      e.scope check_eb56fef7b0da_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_eb56fef7b0da_32.conduct = .yes ∧ e.qualification check_eb56fef7b0da_32.aspect check_eb56fef7b0da_32.conduct = .yes) ∧
    (review check_eb56fef7b0da_32 e = .wrongQualification ↔
      e.scope check_eb56fef7b0da_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_eb56fef7b0da_32.conduct = .yes ∧ e.qualification check_eb56fef7b0da_32.aspect check_eb56fef7b0da_32.conduct = .no) :=
  outcomes check_eb56fef7b0da_32 e
example : tests check_eb56fef7b0da_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
