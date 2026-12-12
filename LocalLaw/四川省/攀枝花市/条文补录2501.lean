import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第十五条（节选）　有关专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_9f0735402250_15 : Rule := ⟨"有关专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_9f0735402250_15 (e : Evidence) :
    review check_9f0735402250_15 e = .met ↔ fulfilled check_9f0735402250_15 e :=
  met_iff check_9f0735402250_15 e
example : tests check_9f0735402250_15 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第三十条（节选）　生活垃圾产生者应当按照规定缴纳生活垃圾处理费。
行动与明示依据核对
-/
def check_f6dbdcda5567_30 : Rule := ⟨"生活垃圾产生者", .reference, "按照规定", "缴纳生活垃圾处理费"⟩
theorem rule_f6dbdcda5567_30 (e : Evidence) :
    review check_f6dbdcda5567_30 e = .met ↔ fulfilled check_f6dbdcda5567_30 e :=
  met_iff check_f6dbdcda5567_30 e
example : tests check_f6dbdcda5567_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第十条（节选）　建设单位应当按照批准的设计方案进行施工。
行动与明示依据核对
-/
def check_7d6264079e64_10 : Rule := ⟨"建设单位", .reference, "按照批准的设计方案", "进行施工"⟩
theorem rule_7d6264079e64_10 (e : Evidence) :
    review check_7d6264079e64_10 e = .met ↔ fulfilled check_7d6264079e64_10 e :=
  met_iff check_7d6264079e64_10 e
example : tests check_7d6264079e64_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第十二条（节选）　安宁河流域县级以上地方人民政府应当依法落实长江流域规划体系，
行动合法性核对
-/
def check_bfeb50896226_12 : Rule := ⟨"安宁河流域县级以上地方人民政府", .lawful, "依法", "落实长江流域规划体系"⟩
theorem rule_bfeb50896226_12 (e : Evidence) :
    review check_bfeb50896226_12 e = .met ↔ fulfilled check_bfeb50896226_12 e :=
  met_iff check_bfeb50896226_12 e
example : tests check_bfeb50896226_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第三十条（节选）　各相关部门应当根据职责完善教育指导、检查监督、投诉举报、奖励惩戒等文明行为促进工作机制。
行动与明示依据核对
-/
def check_541bb13ef9fa_30 : Rule := ⟨"各相关部门", .reference, "根据职责", "完善教育指导、检查监督、投诉举报、奖励惩戒等文明行为促进工作机制"⟩
theorem rule_541bb13ef9fa_30 (e : Evidence) :
    review check_541bb13ef9fa_30 e = .met ↔ fulfilled check_541bb13ef9fa_30 e :=
  met_iff check_541bb13ef9fa_30 e
example : tests check_541bb13ef9fa_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第三十五条（节选）　小区物业服务企业及其他管理人，应当积极支持、配合地方政府和基层群众性自治组织的文明行为促进工作。
办理程度核对
-/
def check_541bb13ef9fa_35 : Rule := ⟨"小区物业服务企业及其他管理人，", .quality, "积极", "支持、配合地方政府和基层群众性自治组织的文明行为促进工作"⟩
theorem rule_541bb13ef9fa_35 (e : Evidence) :
    review check_541bb13ef9fa_35 e = .met ↔ fulfilled check_541bb13ef9fa_35 e :=
  met_iff check_541bb13ef9fa_35 e
example : tests check_541bb13ef9fa_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第三十四条（节选）　对参加森林草原防火值班、火灾扑救的人员，无法安排补休的，应当按规定给予补助。
行动与明示依据核对
-/
def check_c23d817f35af_34 : Rule := ⟨"对参加森林草原防火值班、火灾扑救的人员，无法安排补休的，", .reference, "按规定", "给予补助"⟩
theorem rule_c23d817f35af_34 (e : Evidence) :
    review check_c23d817f35af_34 e = .met ↔ fulfilled check_c23d817f35af_34 e :=
  met_iff check_c23d817f35af_34 e
example : tests check_c23d817f35af_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
