import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第十条（节选）　市人民代表大会常务委员会法制工作机构负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_9f0735402250_10 : Rule := ⟨.direct, "市人民代表大会常务委员会法制工作机构", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_9f0735402250_10 (x : Record) :
    assess check_9f0735402250_10 x = .missing ↔
      x.inScope check_9f0735402250_10.office check_9f0735402250_10.matter = .yes ∧
      allocation check_9f0735402250_10 x = .yes ∧ x.performed check_9f0735402250_10.office check_9f0735402250_10.matter = .no :=
  missing_iff _ _
example : tests check_9f0735402250_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第三十二条（节选）　市、县（区）人民政府城市市容和环境卫生主管部门负责组织开展厨余垃圾资源化、无害化处理工作。
直接负责事项
-/
def check_f6dbdcda5567_32 : Rule := ⟨.direct, "市、县（区）人民政府城市市容和环境卫生主管部门", "组织开展厨余垃圾资源化、无害化处理工作"⟩
theorem rule_f6dbdcda5567_32 (x : Record) :
    assess check_f6dbdcda5567_32 x = .missing ↔
      x.inScope check_f6dbdcda5567_32.office check_f6dbdcda5567_32.matter = .yes ∧
      allocation check_f6dbdcda5567_32 x = .yes ∧ x.performed check_f6dbdcda5567_32.office check_f6dbdcda5567_32.matter = .no :=
  missing_iff _ _
example : tests check_f6dbdcda5567_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第五条（节选）　发展改革、国土资源、环境保护、住房城乡建设、交通运输、水务、林业等部门应当按照各自职责，协同做好城市绿化的监督管理工作。
职责分工事项
-/
def check_7d6264079e64_5 : Rule := ⟨.allocated, "发展改革、国土资源、环境保护、住房城乡建设、交通运输、水务、林业等部门", "协同做好城市绿化的监督管理工作"⟩
theorem rule_7d6264079e64_5 (x : Record) :
    assess check_7d6264079e64_5 x = .missing ↔
      x.inScope check_7d6264079e64_5.office check_7d6264079e64_5.matter = .yes ∧
      allocation check_7d6264079e64_5 x = .yes ∧ x.performed check_7d6264079e64_5.office check_7d6264079e64_5.matter = .no :=
  missing_iff _ _
example : tests check_7d6264079e64_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第四条（节选）　安宁河流域乡（镇）人民政府按照各自职责做好安宁河流域保护工作。
职责分工事项
-/
def check_bfeb50896226_4 : Rule := ⟨.allocated, "安宁河流域乡（镇）人民政府", "做好安宁河流域保护工作"⟩
theorem rule_bfeb50896226_4 (x : Record) :
    assess check_bfeb50896226_4 x = .missing ↔
      x.inScope check_bfeb50896226_4.office check_bfeb50896226_4.matter = .yes ∧
      allocation check_bfeb50896226_4 x = .yes ∧ x.performed check_bfeb50896226_4.office check_bfeb50896226_4.matter = .no :=
  missing_iff _ _
example : tests check_bfeb50896226_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第六条（节选）　市、县（区）精神文明建设工作机构负责本区域内文明行为促进工作的统筹规划、指导协调、督促检查和测评评估等工作。
直接负责事项
-/
def check_541bb13ef9fa_6 : Rule := ⟨.direct, "市、县（区）精神文明建设工作机构", "本区域内文明行为促进工作的统筹规划、指导协调、督促检查和测评评估等工作"⟩
theorem rule_541bb13ef9fa_6 (x : Record) :
    assess check_541bb13ef9fa_6 x = .missing ↔
      x.inScope check_541bb13ef9fa_6.office check_541bb13ef9fa_6.matter = .yes ∧
      allocation check_541bb13ef9fa_6 x = .yes ∧ x.performed check_541bb13ef9fa_6.office check_541bb13ef9fa_6.matter = .no :=
  missing_iff _ _
example : tests check_541bb13ef9fa_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
