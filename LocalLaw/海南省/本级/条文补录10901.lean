import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第八条（节选）　核心保护区和一般控制区的区域范围，按照海南热带雨林国家公园总体规划确定。
明示办理依据和办理记录
-/
def check_498efbd5e64d_8 : Rule :=
  ⟨"核心保护区和一般控制区的区域范围，", .standard, "按照海南热带雨林国家公园总体规划", "确定"⟩
theorem rule_498efbd5e64d_8 (e : Evidence) :
    review check_498efbd5e64d_8 e = .recorded ↔ e.scope check_498efbd5e64d_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_498efbd5e64d_8 e = .yes ∧ e.record check_498efbd5e64d_8.action = .yes ∧
      e.follows check_498efbd5e64d_8.basis check_498efbd5e64d_8.action = .yes :=
  recorded_iff check_498efbd5e64d_8 e
example : tests check_498efbd5e64d_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第五十一条（节选）　罢免程序依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律、法规的有关规定执行。
明示办理依据和办理记录
-/
def check_3763467d367c_51 : Rule :=
  ⟨"罢免程序", .standard, "依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律、法规的有关规定", "执行"⟩
theorem rule_3763467d367c_51 (e : Evidence) :
    review check_3763467d367c_51 e = .recorded ↔ e.scope check_3763467d367c_51.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3763467d367c_51 e = .yes ∧ e.record check_3763467d367c_51.action = .yes ∧
      e.follows check_3763467d367c_51.basis check_3763467d367c_51.action = .yes :=
  recorded_iff check_3763467d367c_51 e
example : tests check_3763467d367c_51 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第十七条（节选）　秘书处根据需要设立若干工作机构，在秘书长领导下办理主席团交付的事项和处理会议的日常事务工作。
所据情况和办理记录
-/
def check_0b5ffb63b6d9_17 : Rule :=
  ⟨"秘书处", .circumstance, "根据需要", "设立若干工作机构，在秘书长领导下办理主席团交付的事项和处理会议的日常事务工作"⟩
theorem rule_0b5ffb63b6d9_17 (e : Evidence) :
    review check_0b5ffb63b6d9_17 e = .recorded ↔ e.scope check_0b5ffb63b6d9_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0b5ffb63b6d9_17 e = .yes ∧ e.record check_0b5ffb63b6d9_17.action = .yes ∧
      e.follows check_0b5ffb63b6d9_17.basis check_0b5ffb63b6d9_17.action = .yes :=
  recorded_iff check_0b5ffb63b6d9_17 e
example : tests check_0b5ffb63b6d9_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第六条（节选）　县级以上人大各专门委员会、人大常委会其他工作机构（以下统称相关专工委）按照职责分工负责对有关规范性文件开展同步审查等工作。
授权范围和办理记录
-/
def check_df5c3177541b_6 : Rule :=
  ⟨"县级以上人大各专门委员会、人大常委会其他工作机构（以下统称相关专工委）", .authorization, "按照职责分工", "负责对有关规范性文件开展同步审查等工作"⟩
theorem rule_df5c3177541b_6 (e : Evidence) :
    review check_df5c3177541b_6 e = .recorded ↔ e.scope check_df5c3177541b_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_df5c3177541b_6 e = .yes ∧ e.record check_df5c3177541b_6.action = .yes ∧
      e.follows check_df5c3177541b_6.basis check_df5c3177541b_6.action = .yes :=
  recorded_iff check_df5c3177541b_6 e
example : tests check_df5c3177541b_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第二十八条（节选）　工会建立后，筹备金依照有关规定返还该单位工会。
明示办理依据和办理记录
-/
def check_b30070b3e33a_28 : Rule :=
  ⟨"工会建立后，筹备金", .standard, "依照有关规定", "返还该单位工会"⟩
theorem rule_b30070b3e33a_28 (e : Evidence) :
    review check_b30070b3e33a_28 e = .recorded ↔ e.scope check_b30070b3e33a_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b30070b3e33a_28 e = .yes ∧ e.record check_b30070b3e33a_28.action = .yes ∧
      e.follows check_b30070b3e33a_28.basis check_b30070b3e33a_28.action = .yes :=
  recorded_iff check_b30070b3e33a_28 e
example : tests check_b30070b3e33a_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第三十四条（节选）　服现役义务兵的优抚，按照本省有关优抚规定办理。
明示办理依据和办理记录
-/
def check_01ae8465a5f7_34 : Rule :=
  ⟨"服现役义务兵的优抚，", .standard, "按照本省有关优抚规定", "办理"⟩
theorem rule_01ae8465a5f7_34 (e : Evidence) :
    review check_01ae8465a5f7_34 e = .recorded ↔ e.scope check_01ae8465a5f7_34.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_01ae8465a5f7_34 e = .yes ∧ e.record check_01ae8465a5f7_34.action = .yes ∧
      e.follows check_01ae8465a5f7_34.basis check_01ae8465a5f7_34.action = .yes :=
  recorded_iff check_01ae8465a5f7_34 e
example : tests check_01ae8465a5f7_34 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第七条（节选）　副总林长按照分工，督促落实本责任区林业资源保护发展责任，协调解决影响重要生态区域和生态脆弱区域林业资源安全的重大问题。
授权范围和办理记录
-/
def check_6da3d22aaf0e_7 : Rule :=
  ⟨"副总林长", .authorization, "按照分工", "督促落实本责任区林业资源保护发展责任，协调解决影响重要生态区域和生态脆弱区域林业资源安全的重大问题"⟩
theorem rule_6da3d22aaf0e_7 (e : Evidence) :
    review check_6da3d22aaf0e_7 e = .recorded ↔ e.scope check_6da3d22aaf0e_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6da3d22aaf0e_7 e = .yes ∧ e.record check_6da3d22aaf0e_7.action = .yes ∧
      e.follows check_6da3d22aaf0e_7.basis check_6da3d22aaf0e_7.action = .yes :=
  recorded_iff check_6da3d22aaf0e_7 e
example : tests check_6da3d22aaf0e_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第十六条（节选）　生态保护红线内的自然保护区、饮用水水源保护区等各类保护区域，相关保护规定与本规定不一致的，按照最严格的保护规定执行。
明示办理依据和办理记录
-/
def check_5b94af03ea2b_16 : Rule :=
  ⟨"生态保护红线内的自然保护区、饮用水水源保护区等各类保护区域，相关保护规定与本规定不一致的，", .standard, "按照最严格的保护规定", "执行"⟩
theorem rule_5b94af03ea2b_16 (e : Evidence) :
    review check_5b94af03ea2b_16 e = .recorded ↔ e.scope check_5b94af03ea2b_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5b94af03ea2b_16 e = .yes ∧ e.record check_5b94af03ea2b_16.action = .yes ∧
      e.follows check_5b94af03ea2b_16.basis check_5b94af03ea2b_16.action = .yes :=
  recorded_iff check_5b94af03ea2b_16 e
example : tests check_5b94af03ea2b_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
