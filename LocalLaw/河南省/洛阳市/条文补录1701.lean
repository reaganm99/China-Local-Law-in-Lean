import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对专利工作的领导，
加强工作
-/
def check_a1bbd7e17e95_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对专利工作的领导"⟩
theorem rule_a1bbd7e17e95_4 (e : Evidence) :
    review check_a1bbd7e17e95_4 e = .missing ↔ gap check_a1bbd7e17e95_4 e :=
  gap_iff check_a1bbd7e17e95_4 e
example : tests check_a1bbd7e17e95_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第四条（节选）　市、县、区人民政府应当加强对伊洛河流域保护管理工作的组织领导，
加强工作
-/
def check_935c4c01bb83_4 : Rule := ⟨"市、县、区人民政府", .strengthen, "对伊洛河流域保护管理工作的组织领导"⟩
theorem rule_935c4c01bb83_4 (e : Evidence) :
    review check_935c4c01bb83_4 e = .missing ↔ gap check_935c4c01bb83_4 e :=
  gap_iff check_935c4c01bb83_4 e
example : tests check_935c4c01bb83_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第二十四条（节选）　市、县、区人民政府应当组织开展本行政区域内化学品生产企业以及工业集聚区、垃圾填埋场、加油站、储油库、矿山、尾矿库、危险废物处置场等地下水重点污染源和周边地下水环境风险隐患的调查评估，
组织开展活动
-/
def check_935c4c01bb83_24 : Rule := ⟨"市、县、区人民政府", .organizeConduct, "本行政区域内化学品生产企业以及工业集聚区、垃圾填埋场、加油站、储油库、矿山、尾矿库、危险废物处置场等地下水重点污染源和周边地下水环境风险隐患的调查评估"⟩
theorem rule_935c4c01bb83_24 (e : Evidence) :
    review check_935c4c01bb83_24 e = .missing ↔ gap check_935c4c01bb83_24 e :=
  gap_iff check_935c4c01bb83_24 e
example : tests check_935c4c01bb83_24 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第二十五条（节选）　市、县、区人民政府应当加强伊洛河流域水生态保护与修复工作，
加强工作
-/
def check_935c4c01bb83_25 : Rule := ⟨"市、县、区人民政府", .strengthen, "伊洛河流域水生态保护与修复工作"⟩
theorem rule_935c4c01bb83_25 (e : Evidence) :
    review check_935c4c01bb83_25 e = .missing ↔ gap check_935c4c01bb83_25 e :=
  gap_iff check_935c4c01bb83_25 e
example : tests check_935c4c01bb83_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第二十九条（节选）　市、县、区人民政府应当加强水土流失综合治理，
加强工作
-/
def check_935c4c01bb83_29 : Rule := ⟨"市、县、区人民政府", .strengthen, "水土流失综合治理"⟩
theorem rule_935c4c01bb83_29 (e : Evidence) :
    review check_935c4c01bb83_29 e = .missing ↔ gap check_935c4c01bb83_29 e :=
  gap_iff check_935c4c01bb83_29 e
example : tests check_935c4c01bb83_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第三十条（节选）　市、县、区人民政府应当组织自然资源和规划、水行政、生态环境、林业等部门，
组织活动
-/
def check_935c4c01bb83_30 : Rule := ⟨"市、县、区人民政府", .organize, "自然资源和规划、水行政、生态环境、林业等部门"⟩
theorem rule_935c4c01bb83_30 (e : Evidence) :
    review check_935c4c01bb83_30 e = .missing ↔ gap check_935c4c01bb83_30 e :=
  gap_iff check_935c4c01bb83_30 e
example : tests check_935c4c01bb83_30 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第五条（节选）　市、县、区人民政府应当加强对住宅物业管理工作的领导，
加强工作
-/
def check_f5f9713e0230_5 : Rule := ⟨"市、县、区人民政府", .strengthen, "对住宅物业管理工作的领导"⟩
theorem rule_f5f9713e0230_5 (e : Evidence) :
    review check_f5f9713e0230_5 e = .missing ↔ gap check_f5f9713e0230_5 e :=
  gap_iff check_f5f9713e0230_5 e
example : tests check_f5f9713e0230_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第三十三条（节选）　物业服务人应当加强对员工、物业服务外包人员的文明服务教育和管理。
加强工作
-/
def check_f5f9713e0230_33 : Rule := ⟨"物业服务人", .strengthen, "对员工、物业服务外包人员的文明服务教育和管理"⟩
theorem rule_f5f9713e0230_33 (e : Evidence) :
    review check_f5f9713e0230_33 e = .missing ↔ gap check_f5f9713e0230_33 e :=
  gap_iff check_f5f9713e0230_33 e
example : tests check_f5f9713e0230_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第五条（节选）　市、县、区人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_9b3fd1a20095_5 : Rule := ⟨"市、县、区人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_9b3fd1a20095_5 (e : Evidence) :
    review check_9b3fd1a20095_5 e = .missing ↔ gap check_9b3fd1a20095_5 e :=
  gap_iff check_9b3fd1a20095_5 e
example : tests check_9b3fd1a20095_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第九条（节选）　乡、镇人民政府应当组织编制本辖区内的乡规划、村庄规划，
组织活动
-/
def check_a3a759068a4b_9 : Rule := ⟨"乡、镇人民政府", .organize, "编制本辖区内的乡规划、村庄规划"⟩
theorem rule_a3a759068a4b_9 (e : Evidence) :
    review check_a3a759068a4b_9 e = .missing ↔ gap check_a3a759068a4b_9 e :=
  gap_iff check_a3a759068a4b_9 e
example : tests check_a3a759068a4b_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第九条（节选）　市、区人民政府及有关部门应当加强城市河渠保护宣传教育，
加强工作
-/
def check_cb13cb02385b_9 : Rule := ⟨"市、区人民政府及有关部门", .strengthen, "城市河渠保护宣传教育"⟩
theorem rule_cb13cb02385b_9 (e : Evidence) :
    review check_cb13cb02385b_9 e = .missing ↔ gap check_cb13cb02385b_9 e :=
  gap_iff check_cb13cb02385b_9 e
example : tests check_cb13cb02385b_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第二十一条（节选）　市、区水行政主管部门应当加强城市河渠养护工作的监督检查，
加强工作
-/
def check_cb13cb02385b_21 : Rule := ⟨"市、区水行政主管部门", .strengthen, "城市河渠养护工作的监督检查"⟩
theorem rule_cb13cb02385b_21 (e : Evidence) :
    review check_cb13cb02385b_21 e = .missing ↔ gap check_cb13cb02385b_21 e :=
  gap_iff check_cb13cb02385b_21 e
example : tests check_cb13cb02385b_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第二十六条（节选）　市、区人民政府有关部门应当加强涉水安全的宣传教育工作。
加强工作
-/
def check_cb13cb02385b_26 : Rule := ⟨"市、区人民政府有关部门", .strengthen, "涉水安全的宣传教育工作"⟩
theorem rule_cb13cb02385b_26 (e : Evidence) :
    review check_cb13cb02385b_26 e = .missing ↔ gap check_cb13cb02385b_26 e :=
  gap_iff check_cb13cb02385b_26 e
example : tests check_cb13cb02385b_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第三十条（节选）　市、县、区人民政府应当加强对城市绿地系统规划、城市绿线划定以及实施情况的监督检查。
加强工作
-/
def check_c00ed16539d1_30 : Rule := ⟨"市、县、区人民政府", .strengthen, "对城市绿地系统规划、城市绿线划定以及实施情况的监督检查"⟩
theorem rule_c00ed16539d1_30 (e : Evidence) :
    review check_c00ed16539d1_30 e = .missing ↔ gap check_c00ed16539d1_30 e :=
  gap_iff check_c00ed16539d1_30 e
example : tests check_c00ed16539d1_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第四条（节选）　市、县、区人民政府应当加强对牡丹保护与发展工作的领导，
加强工作
-/
def check_7028c42ba2d4_4 : Rule := ⟨"市、县、区人民政府", .strengthen, "对牡丹保护与发展工作的领导"⟩
theorem rule_7028c42ba2d4_4 (e : Evidence) :
    review check_7028c42ba2d4_4 e = .missing ↔ gap check_7028c42ba2d4_4 e :=
  gap_iff check_7028c42ba2d4_4 e
example : tests check_7028c42ba2d4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第十四条（节选）　城市管理、林业部门应当加强牡丹观赏园规划、建设和管理工作，
加强工作
-/
def check_7028c42ba2d4_14 : Rule := ⟨"城市管理、林业部门", .strengthen, "牡丹观赏园规划、建设和管理工作"⟩
theorem rule_7028c42ba2d4_14 (e : Evidence) :
    review check_7028c42ba2d4_14 e = .missing ↔ gap check_7028c42ba2d4_14 e :=
  gap_iff check_7028c42ba2d4_14 e
example : tests check_7028c42ba2d4_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第五条（节选）　市、县（区）人民政府应当加强对湿地保护工作的领导，
加强工作
-/
def check_feaebb307d06_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对湿地保护工作的领导"⟩
theorem rule_feaebb307d06_5 (e : Evidence) :
    review check_feaebb307d06_5 e = .missing ↔ gap check_feaebb307d06_5 e :=
  gap_iff check_feaebb307d06_5 e
example : tests check_feaebb307d06_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第三十二条（节选）　市、县（区）人民政府应当组织林业、水行政、自然资源和规划、生态环境、住房和城乡建设、农业农村、城市管理、公安等部门建立湿地执法协作机制，
组织活动
-/
def check_feaebb307d06_32 : Rule := ⟨"市、县（区）人民政府", .organize, "林业、水行政、自然资源和规划、生态环境、住房和城乡建设、农业农村、城市管理、公安等部门建立湿地执法协作机制"⟩
theorem rule_feaebb307d06_32 (e : Evidence) :
    review check_feaebb307d06_32 e = .missing ↔ gap check_feaebb307d06_32 e :=
  gap_iff check_feaebb307d06_32 e
example : tests check_feaebb307d06_32 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第五条（节选）　市、县（市）燃气管理部门和燃气经营企业应当加强对燃气法律、法规、燃气安全使用知识的宣传，
加强工作
-/
def check_615ac503356b_5 : Rule := ⟨"市、县（市）燃气管理部门和燃气经营企业", .strengthen, "对燃气法律、法规、燃气安全使用知识的宣传"⟩
theorem rule_615ac503356b_5 (e : Evidence) :
    review check_615ac503356b_5 e = .missing ↔ gap check_615ac503356b_5 e :=
  gap_iff check_615ac503356b_5 e
example : tests check_615ac503356b_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第四条（节选）　各级人民政府和有关部门应当加强对节约用水工作的领导，
加强工作
-/
def check_e0e9044255aa_4 : Rule := ⟨"各级人民政府和有关部门", .strengthen, "对节约用水工作的领导"⟩
theorem rule_e0e9044255aa_4 (e : Evidence) :
    review check_e0e9044255aa_4 e = .missing ↔ gap check_e0e9044255aa_4 e :=
  gap_iff check_e0e9044255aa_4 e
example : tests check_e0e9044255aa_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第二十二条（节选）　审计部门应当加强对加价水费管理和使用情况的审计监督。
加强工作
-/
def check_e0e9044255aa_22 : Rule := ⟨"审计部门", .strengthen, "对加价水费管理和使用情况的审计监督"⟩
theorem rule_e0e9044255aa_22 (e : Evidence) :
    review check_e0e9044255aa_22 e = .missing ↔ gap check_e0e9044255aa_22 e :=
  gap_iff check_e0e9044255aa_22 e
example : tests check_e0e9044255aa_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第十条（节选）　文化主管部门和有关部门应当加强监督管理。
加强工作
-/
def check_aef6dd94e169_10 : Rule := ⟨"文化主管部门和有关部门", .strengthen, "监督管理"⟩
theorem rule_aef6dd94e169_10 (e : Evidence) :
    review check_aef6dd94e169_10 e = .missing ↔ gap check_aef6dd94e169_10 e :=
  gap_iff check_aef6dd94e169_10 e
example : tests check_aef6dd94e169_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
