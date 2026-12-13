import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第九条（节选）　职工代表大会按照民主集中制原则行使职权。
明示办理依据和办理记录
-/
def check_441b8cf717e2_9 : Rule :=
  ⟨"职工代表大会", .standard, "按照民主集中制原则", "行使职权"⟩
theorem rule_441b8cf717e2_9 (e : Evidence) :
    review check_441b8cf717e2_9 e = .recorded ↔ e.scope check_441b8cf717e2_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_441b8cf717e2_9 e = .yes ∧ e.record check_441b8cf717e2_9.action = .yes ∧
      e.follows check_441b8cf717e2_9.basis check_441b8cf717e2_9.action = .yes :=
  recorded_iff check_441b8cf717e2_9 e
example : tests check_441b8cf717e2_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第二十条（节选）　职工代表大会团（组）长联席会议根据职工代表大会的授权，负责确定推荐劳动模范和先进工作者人选，并向下一次职工代表大会报告并予以确认。
授权范围和办理记录
-/
def check_441b8cf717e2_20 : Rule :=
  ⟨"职工代表大会团（组）长联席会议", .authorization, "根据职工代表大会的授权", "负责确定推荐劳动模范和先进工作者人选，并向下一次职工代表大会报告并予以确认"⟩
theorem rule_441b8cf717e2_20 (e : Evidence) :
    review check_441b8cf717e2_20 e = .recorded ↔ e.scope check_441b8cf717e2_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_441b8cf717e2_20 e = .yes ∧ e.record check_441b8cf717e2_20.action = .yes ∧
      e.follows check_441b8cf717e2_20.basis check_441b8cf717e2_20.action = .yes :=
  recorded_iff check_441b8cf717e2_20 e
example : tests check_441b8cf717e2_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第二十一条（节选）　职工代表大会对依照本条例第十九条、第二十条规定研究处理、通过的事项具有最终审定权。
明示办理依据和办理记录
-/
def check_441b8cf717e2_21 : Rule :=
  ⟨"职工代表大会对", .standard, "依照本条例第十九条、第二十条规定", "研究处理、通过的事项具有最终审定权"⟩
theorem rule_441b8cf717e2_21 (e : Evidence) :
    review check_441b8cf717e2_21 e = .recorded ↔ e.scope check_441b8cf717e2_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_441b8cf717e2_21 e = .yes ∧ e.record check_441b8cf717e2_21.action = .yes ∧
      e.follows check_441b8cf717e2_21.basis check_441b8cf717e2_21.action = .yes :=
  recorded_iff check_441b8cf717e2_21 e
example : tests check_441b8cf717e2_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第十条（节选）　鼓励乡镇企业建立技术开发中心,对达到市级标准的,由市乡镇企业行政主管部门予以资金支持;达到国家、省级标准的,按照有关规定享受优惠政策。
明示办理依据和办理记录
-/
def check_e36ff1fd41be_10 : Rule :=
  ⟨"鼓励乡镇企业建立技术开发中心,对达到市级标准的,由市乡镇企业行政主管部门予以资金支持;达到国家、省级标准的,", .standard, "按照有关规定", "享受优惠政策"⟩
theorem rule_e36ff1fd41be_10 (e : Evidence) :
    review check_e36ff1fd41be_10 e = .recorded ↔ e.scope check_e36ff1fd41be_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e36ff1fd41be_10 e = .yes ∧ e.record check_e36ff1fd41be_10.action = .yes ∧
      e.follows check_e36ff1fd41be_10.basis check_e36ff1fd41be_10.action = .yes :=
  recorded_iff check_e36ff1fd41be_10 e
example : tests check_e36ff1fd41be_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第二十四条（节选）　在泉水补给区及汇集出露区的山体、河道保护范围内，按照《济南市山体保护办法》《济南市河道管理保护条例》规定的管控要求执行。
明示办理依据和办理记录
-/
def check_c423a8a4710f_24 : Rule :=
  ⟨"在泉水补给区及汇集出露区的山体、河道保护范围内，", .standard, "按照《济南市山体保护办法》《济南市河道管理保护条例》规定的管控要求", "执行"⟩
theorem rule_c423a8a4710f_24 (e : Evidence) :
    review check_c423a8a4710f_24 e = .recorded ↔ e.scope check_c423a8a4710f_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c423a8a4710f_24 e = .yes ∧ e.record check_c423a8a4710f_24.action = .yes ∧
      e.follows check_c423a8a4710f_24.basis check_c423a8a4710f_24.action = .yes :=
  recorded_iff check_c423a8a4710f_24 e
example : tests check_c423a8a4710f_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第二十六条（节选）　本市市区内的国办幼儿园园舍、场地管理依照本办法执行。
明示办理依据和办理记录
-/
def check_321077a1d650_26 : Rule :=
  ⟨"本市市区内的国办幼儿园园舍、场地管理", .standard, "依照本办法", "执行"⟩
theorem rule_321077a1d650_26 (e : Evidence) :
    review check_321077a1d650_26 e = .recorded ↔ e.scope check_321077a1d650_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_321077a1d650_26 e = .yes ∧ e.record check_321077a1d650_26.action = .yes ∧
      e.follows check_321077a1d650_26.basis check_321077a1d650_26.action = .yes :=
  recorded_iff check_321077a1d650_26 e
example : tests check_321077a1d650_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第十八条（节选）　协商不一致的，由住宅所在地镇人民政府、街道办事处、社区居民委员会，依照法定职权与程序，组织调解，在平等协商基础上自愿达成调解协议。
明示办理依据和办理记录
-/
def check_42993a6cb260_18 : Rule :=
  ⟨"协商不一致的，由住宅所在地镇人民政府、街道办事处、社区居民委员会，", .standard, "依照法定职权与程序", "组织调解，在平等协商基础上自愿达成调解协议"⟩
theorem rule_42993a6cb260_18 (e : Evidence) :
    review check_42993a6cb260_18 e = .recorded ↔ e.scope check_42993a6cb260_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_42993a6cb260_18 e = .yes ∧ e.record check_42993a6cb260_18.action = .yes ∧
      e.follows check_42993a6cb260_18.basis check_42993a6cb260_18.action = .yes :=
  recorded_iff check_42993a6cb260_18 e
example : tests check_42993a6cb260_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第四条（节选）　市、县（市、区）人民政府地震工作主管部门或者机构（以下简称地震工作主管部门），与发展改革、城乡建设、城乡规划、国土资源、财政、民政、卫生等有关部门，按照职责分工共同做好防震减灾工作。
授权范围和办理记录
-/
def check_6130f85cc416_4 : Rule :=
  ⟨"市、县（市、区）人民政府地震工作主管部门或者机构（以下简称地震工作主管部门），与发展改革、城乡建设、城乡规划、国土资源、财政、民政、卫生等有关部门，", .authorization, "按照职责分工", "共同做好防震减灾工作"⟩
theorem rule_6130f85cc416_4 (e : Evidence) :
    review check_6130f85cc416_4 e = .recorded ↔ e.scope check_6130f85cc416_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6130f85cc416_4 e = .yes ∧ e.record check_6130f85cc416_4.action = .yes ∧
      e.follows check_6130f85cc416_4.basis check_6130f85cc416_4.action = .yes :=
  recorded_iff check_6130f85cc416_4 e
example : tests check_6130f85cc416_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
