import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第六十八条（节选）　市人民代表大会常务委员会有关工作机构负责对口联系部门、单位的法规清理工作的督促、检查和指导工作。
直接负责事项
-/
def check_344d81a25f43_68 : Rule := ⟨.direct, "市人民代表大会常务委员会有关工作机构", "对口联系部门、单位的法规清理工作的督促、检查和指导工作"⟩
theorem rule_344d81a25f43_68 (x : Record) :
    assess check_344d81a25f43_68 x = .missing ↔
      x.inScope check_344d81a25f43_68.office check_344d81a25f43_68.matter = .yes ∧
      allocation check_344d81a25f43_68 x = .yes ∧ x.performed check_344d81a25f43_68.office check_344d81a25f43_68.matter = .no :=
  missing_iff _ _
example : tests check_344d81a25f43_68 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第五条（节选）　市、县（区）人民政府负责城市管理的部门主管养犬管理工作；
直接负责事项
-/
def check_e400bf82e349_5 : Rule := ⟨.direct, "市、县（区）人民政府", "城市管理的部门主管养犬管理工作"⟩
theorem rule_e400bf82e349_5 (x : Record) :
    assess check_e400bf82e349_5 x = .missing ↔
      x.inScope check_e400bf82e349_5.office check_e400bf82e349_5.matter = .yes ∧
      allocation check_e400bf82e349_5 x = .yes ∧ x.performed check_e400bf82e349_5.office check_e400bf82e349_5.matter = .no :=
  missing_iff _ _
example : tests check_e400bf82e349_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第四条（节选）　乡镇人民政府负责组织实施本行政区域内和美乡村建设及其管理活动。
直接负责事项
-/
def check_a64400ca802b_4 : Rule := ⟨.direct, "乡镇人民政府", "组织实施本行政区域内和美乡村建设及其管理活动"⟩
theorem rule_a64400ca802b_4 (x : Record) :
    assess check_a64400ca802b_4 x = .missing ↔
      x.inScope check_a64400ca802b_4.office check_a64400ca802b_4.matter = .yes ∧
      allocation check_a64400ca802b_4 x = .yes ∧ x.performed check_a64400ca802b_4.office check_a64400ca802b_4.matter = .no :=
  missing_iff _ _
example : tests check_a64400ca802b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第五条（节选）　市、县（区）人民政府住房和城乡建设主管部门负责做好农村住房建设的指导协调和历史文化名村、传统村落保护的监督管理。
直接负责事项
-/
def check_a64400ca802b_5 : Rule := ⟨.direct, "市、县（区）人民政府住房和城乡建设主管部门", "做好农村住房建设的指导协调和历史文化名村、传统村落保护的监督管理"⟩
theorem rule_a64400ca802b_5 (x : Record) :
    assess check_a64400ca802b_5 x = .missing ↔
      x.inScope check_a64400ca802b_5.office check_a64400ca802b_5.matter = .yes ∧
      allocation check_a64400ca802b_5 x = .yes ∧ x.performed check_a64400ca802b_5.office check_a64400ca802b_5.matter = .no :=
  missing_iff _ _
example : tests check_a64400ca802b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第六条（节选）　宕昌县人民政府负责哈达铺红军长征旧址的保护、传承利用工作。
直接负责事项
-/
def check_df932d460ccb_6 : Rule := ⟨.direct, "宕昌县人民政府", "哈达铺红军长征旧址的保护、传承利用工作"⟩
theorem rule_df932d460ccb_6 (x : Record) :
    assess check_df932d460ccb_6 x = .missing ↔
      x.inScope check_df932d460ccb_6.office check_df932d460ccb_6.matter = .yes ∧
      allocation check_df932d460ccb_6 x = .yes ∧ x.performed check_df932d460ccb_6.office check_df932d460ccb_6.matter = .no :=
  missing_iff _ _
example : tests check_df932d460ccb_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第五条（节选）　市住房和城乡建设行政主管部门负责全市城乡环境卫生综合治理监督管理工作。
直接负责事项
-/
def check_f6fb202c9c35_5 : Rule := ⟨.direct, "市住房和城乡建设行政主管部门", "全市城乡环境卫生综合治理监督管理工作"⟩
theorem rule_f6fb202c9c35_5 (x : Record) :
    assess check_f6fb202c9c35_5 x = .missing ↔
      x.inScope check_f6fb202c9c35_5.office check_f6fb202c9c35_5.matter = .yes ∧
      allocation check_f6fb202c9c35_5 x = .yes ∧ x.performed check_f6fb202c9c35_5.office check_f6fb202c9c35_5.matter = .no :=
  missing_iff _ _
example : tests check_f6fb202c9c35_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第五条（节选）　市、县（区）发改、公安、民政、司法行政、财政、自然资源、生态环境、卫生健康、应急管理、市场监管、消防救援等部门在各自职责范围内做好物业管理相关监督管理工作。
职责分工事项
-/
def check_7c74d41aef51_5 : Rule := ⟨.allocated, "市、县（区）发改、公安、民政、司法行政、财政、自然资源、生态环境、卫生健康、应急管理、市场监管、消防救援等部门", "做好物业管理相关监督管理工作"⟩
theorem rule_7c74d41aef51_5 (x : Record) :
    assess check_7c74d41aef51_5 x = .missing ↔
      x.inScope check_7c74d41aef51_5.office check_7c74d41aef51_5.matter = .yes ∧
      allocation check_7c74d41aef51_5 x = .yes ∧ x.performed check_7c74d41aef51_5.office check_7c74d41aef51_5.matter = .no :=
  missing_iff _ _
example : tests check_7c74d41aef51_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第六条（节选）　市、县（区）发展改革、住房和城乡建设、卫生健康、自然资源、财政、林业和草原、交通运输、公安、教育、文广旅、市场监管、应急管理等部门在各自职责范围内做好饮用水水源地保护相关工作。
职责分工事项
-/
def check_83f1837a87aa_6 : Rule := ⟨.allocated, "市、县（区）发展改革、住房和城乡建设、卫生健康、自然资源、财政、林业和草原、交通运输、公安、教育、文广旅、市场监管、应急管理等部门", "做好饮用水水源地保护相关工作"⟩
theorem rule_83f1837a87aa_6 (x : Record) :
    assess check_83f1837a87aa_6 x = .missing ↔
      x.inScope check_83f1837a87aa_6.office check_83f1837a87aa_6.matter = .yes ∧
      allocation check_83f1837a87aa_6 x = .yes ∧ x.performed check_83f1837a87aa_6.office check_83f1837a87aa_6.matter = .no :=
  missing_iff _ _
example : tests check_83f1837a87aa_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
