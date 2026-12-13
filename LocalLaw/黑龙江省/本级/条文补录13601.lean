import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第二十五条（节选）　省人民代表大会会议举行前，财政经济委员会对国民经济和社会发展五年规划草案初稿、国民经济和社会发展计划执行情况与国民经济和社会发展计划草案初稿、预算执行情况和预算草案初步方案，进行初步审查。
指定事件之前的办理记录
-/
def check_0637f9d1bc83_25 : Rule :=
  ⟨"省人民代表大会会议举行", "财政经济委员会对国民经济和社会发展五年规划草案初稿、国民经济和社会发展计划执行情况与国民经济和社会发展计划草案初稿、预算执行情况和预算草案初步方案，进行初步审查", .before⟩
theorem rule_0637f9d1bc83_25 (e : Evidence) :
    recordedInPhase check_0637f9d1bc83_25 e = true ↔ e.sameCase = true ∧
    e.context check_0637f9d1bc83_25.anchor = .yes ∧ e.occurrence check_0637f9d1bc83_25.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0637f9d1bc83_25.mode e = true :=
  timing_iff check_0637f9d1bc83_25 e
example : tests check_0637f9d1bc83_25 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第五条（节选）　在省人民代表大会闭会期间，根据主任会议提名，任免省人大各专门委员会的个别副主任委员和部分委员。
活动期间的办理记录
-/
def check_95416d903dba_5 : Rule :=
  ⟨"在省人民代表大会闭会", "根据主任会议提名，任免省人大各专门委员会的个别副主任委员和部分委员", .within⟩
theorem rule_95416d903dba_5 (e : Evidence) :
    recordedInPhase check_95416d903dba_5 e = true ↔ e.sameCase = true ∧
    e.context check_95416d903dba_5.anchor = .yes ∧ e.occurrence check_95416d903dba_5.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_95416d903dba_5.mode e = true :=
  timing_iff check_95416d903dba_5 e
example : tests check_95416d903dba_5 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第十七条（节选）　人事任免案和撤职案经省人大人事委员会审议后，由主任会议决定是否提交常委会会议审议。
指定事件之后的办理记录
-/
def check_95416d903dba_17 : Rule :=
  ⟨"人事任免案和撤职案经省人大人事委员会审议", "由主任会议决定是否提交常委会会议审议", .after⟩
theorem rule_95416d903dba_17 (e : Evidence) :
    recordedInPhase check_95416d903dba_17 e = true ↔ e.sameCase = true ∧
    e.context check_95416d903dba_17.anchor = .yes ∧ e.occurrence check_95416d903dba_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_95416d903dba_17.mode e = true :=
  timing_iff check_95416d903dba_17 e
example : tests check_95416d903dba_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第三十五条（节选）　常务委员会听取专项工作报告前，主任会议可以组织或者通过委托方式，对有关工作进行调研，形成报告，经主任会议同意，印发常务委员会会议审议参考。
指定事件之前的办理记录
-/
def check_7e6495edd671_35 : Rule :=
  ⟨"常务委员会听取专项工作报告", "主任会议可以组织或者通过委托方式，对有关工作进行调研，形成报告，经主任会议同意，印发常务委员会会议审议参考", .before⟩
theorem rule_7e6495edd671_35 (e : Evidence) :
    recordedInPhase check_7e6495edd671_35 e = true ↔ e.sameCase = true ∧
    e.context check_7e6495edd671_35.anchor = .yes ∧ e.occurrence check_7e6495edd671_35.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_7e6495edd671_35.mode e = true :=
  timing_iff check_7e6495edd671_35 e
example : tests check_7e6495edd671_35 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第七条（节选）　省人民代表大会会议举行前，省人民代表大会常务委员会负责人召集省人民政府、省监察委员会、省高级人民法院、省人民检察院负责人举行联席会议，研究省人民代表大会会议的筹备工作。
指定事件之前的办理记录
-/
def check_812790524f39_7 : Rule :=
  ⟨"省人民代表大会会议举行", "省人民代表大会常务委员会负责人召集省人民政府、省监察委员会、省高级人民法院、省人民检察院负责人举行联席会议，研究省人民代表大会会议的筹备工作", .before⟩
theorem rule_812790524f39_7 (e : Evidence) :
    recordedInPhase check_812790524f39_7 e = true ↔ e.sameCase = true ∧
    e.context check_812790524f39_7.anchor = .yes ∧ e.occurrence check_812790524f39_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_812790524f39_7.mode e = true :=
  timing_iff check_812790524f39_7 e
example : tests check_812790524f39_7 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第三十三条（节选）　从事农村可再生能源工程施工、设备安装以及维修的技术人员，应当经过具备相关资质的培训机构组织的专业技能培训，并经劳动和社会保障部门批准的职业技能鉴定机构鉴定合格，取得职业资格证书后，方可上岗。
指定事件之后的办理记录
-/
def check_fbffbd5cd8bd_33 : Rule :=
  ⟨"从事农村可再生能源工程施工、设备安装以及维修的技术人员，应当经过具备相关资质的培训机构组织的专业技能培训，并经劳动和社会保障部门批准的职业技能鉴定机构鉴定合格，取得职业资格证书", "方可上岗", .after⟩
theorem rule_fbffbd5cd8bd_33 (e : Evidence) :
    recordedInPhase check_fbffbd5cd8bd_33 e = true ↔ e.sameCase = true ∧
    e.context check_fbffbd5cd8bd_33.anchor = .yes ∧ e.occurrence check_fbffbd5cd8bd_33.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_fbffbd5cd8bd_33.mode e = true :=
  timing_iff check_fbffbd5cd8bd_33 e
example : tests check_fbffbd5cd8bd_33 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第十七条（节选）　换届选举工作结束后，选举工作机构即行撤销。
指定事件之后的办理记录
-/
def check_187968d4aeae_17 : Rule :=
  ⟨"换届选举工作结束", "选举工作机构即行撤销", .after⟩
theorem rule_187968d4aeae_17 (e : Evidence) :
    recordedInPhase check_187968d4aeae_17 e = true ↔ e.sameCase = true ∧
    e.context check_187968d4aeae_17.anchor = .yes ∧ e.occurrence check_187968d4aeae_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_187968d4aeae_17.mode e = true :=
  timing_iff check_187968d4aeae_17 e
example : tests check_187968d4aeae_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第五十六条（节选）　代表资格终止后，缺额由原选区补选。
指定事件之后的办理记录
-/
def check_187968d4aeae_56 : Rule :=
  ⟨"代表资格终止", "缺额由原选区补选", .after⟩
theorem rule_187968d4aeae_56 (e : Evidence) :
    recordedInPhase check_187968d4aeae_56 e = true ↔ e.sameCase = true ∧
    e.context check_187968d4aeae_56.anchor = .yes ∧ e.occurrence check_187968d4aeae_56.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_187968d4aeae_56.mode e = true :=
  timing_iff check_187968d4aeae_56 e
example : tests check_187968d4aeae_56 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第十二条（节选）　承租人承租房屋时，应向产权单位提出申请，签订租赁合同后，方可使用。
指定事件之后的办理记录
-/
def check_3cb78e362f64_12 : Rule :=
  ⟨"承租人承租房屋时，应向产权单位提出申请，签订租赁合同", "方可使用", .after⟩
theorem rule_3cb78e362f64_12 (e : Evidence) :
    recordedInPhase check_3cb78e362f64_12 e = true ↔ e.sameCase = true ∧
    e.context check_3cb78e362f64_12.anchor = .yes ∧ e.occurrence check_3cb78e362f64_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3cb78e362f64_12.mode e = true :=
  timing_iff check_3cb78e362f64_12 e
example : tests check_3cb78e362f64_12 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文节选
第十二条（节选）　在植物园内进行科学研究、教学实习和拍摄影视作品等活动，应当经植物园管理机构同意后，在指定的范围内进行。
指定事件之后的办理记录
-/
def check_8ee4c4ac4371_12 : Rule :=
  ⟨"在植物园内进行科学研究、教学实习和拍摄影视作品等活动，应当经植物园管理机构同意", "在指定的范围内进行", .after⟩
theorem rule_8ee4c4ac4371_12 (e : Evidence) :
    recordedInPhase check_8ee4c4ac4371_12 e = true ↔ e.sameCase = true ∧
    e.context check_8ee4c4ac4371_12.anchor = .yes ∧ e.occurrence check_8ee4c4ac4371_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8ee4c4ac4371_12.mode e = true :=
  timing_iff check_8ee4c4ac4371_12 e
example : tests check_8ee4c4ac4371_12 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
