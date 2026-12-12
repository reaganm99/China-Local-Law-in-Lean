import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第十一条（节选）　市供节水行政主管部门应当根据供水专项规划，按照统一的建设规范和标准，编制城镇供水主干管道和镇（街道）、村（社区）管网等输配水设施建设及其改造的年度计划，报市人民政府批准后组织实施；
报批后单项程序核对
-/
def check_489c86034bc0_11 : Rule := ⟨"市供节水行政主管部门应当根据供水专项规划，按照统一的建设规范和标准，编制城镇供水主干管道和镇（街道）、村（社区）管网等输配水设施建设及其改造的年度计划，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_489c86034bc0_11 (e : Evidence) : review check_489c86034bc0_11 e = .met ↔ inOrder check_489c86034bc0_11 e :=
  ordered_iff check_489c86034bc0_11 e
example : tests check_489c86034bc0_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第九条（节选）　市、县地名主管部门应当以城市总体规划为依据，结合本市自然地理特征、发展历史、人文背景和城市建设现状及特点编制和及时调整市、县地名规划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_607306b04582_9 : Rule := ⟨"市、县地名主管部门应当以城市总体规划为依据，结合本市自然地理特征、发展历史、人文背景和城市建设现状及特点编制和及时调整市、县地名规划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_607306b04582_9 (e : Evidence) : review check_607306b04582_9 e = .met ↔ inOrder check_607306b04582_9 e :=
  ordered_iff check_607306b04582_9 e
example : tests check_607306b04582_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第八条（节选）　市区城乡居民最低生活保障标准的确定和调整，由市民政部门会同有关部门制定，报市人民政府批准后公布执行。
报批后两项程序核对
-/
def check_70a9780dd790_8 : Rule := ⟨"市区城乡居民最低生活保障标准的确定和调整，由市民政部门会同有关部门制定，", "报", "市人民政府", .approval, .publish, some .execute⟩
theorem rule_70a9780dd790_8 (e : Evidence) : review check_70a9780dd790_8 e = .met ↔ inOrder check_70a9780dd790_8 e :=
  ordered_iff check_70a9780dd790_8 e
example : tests check_70a9780dd790_8 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第十一条（节选）　市生态环境主管部门按照国家、省大气环境质量要求，划定大气环境质量功能区，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_7be9f2a3a457_11 : Rule := ⟨"市生态环境主管部门按照国家、省大气环境质量要求，划定大气环境质量功能区，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_7be9f2a3a457_11 (e : Evidence) : review check_7be9f2a3a457_11 e = .met ↔ inOrder check_7be9f2a3a457_11 e :=
  ordered_iff check_7be9f2a3a457_11 e
example : tests check_7be9f2a3a457_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第十二条（节选）　市规划和自然资源主管部门会同生态环境、气象等有关部门，根据城市空间布局和大气污染物扩散条件，划定城市清洁空气廊道保护区域，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_7be9f2a3a457_12 : Rule := ⟨"市规划和自然资源主管部门会同生态环境、气象等有关部门，根据城市空间布局和大气污染物扩散条件，划定城市清洁空气廊道保护区域，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_7be9f2a3a457_12 (e : Evidence) : review check_7be9f2a3a457_12 e = .met ↔ inOrder check_7be9f2a3a457_12 e :=
  ordered_iff check_7be9f2a3a457_12 e
example : tests check_7be9f2a3a457_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第二十四条（节选）　市能耗和煤炭消费总量控制主管部门会同有关部门依据省、市节能减排规定，编制阶段性控制能耗和煤炭消费总量实施方案，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_7be9f2a3a457_24 : Rule := ⟨"市能耗和煤炭消费总量控制主管部门会同有关部门依据省、市节能减排规定，编制阶段性控制能耗和煤炭消费总量实施方案，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_7be9f2a3a457_24 (e : Evidence) : review check_7be9f2a3a457_24 e = .met ↔ inOrder check_7be9f2a3a457_24 e :=
  ordered_iff check_7be9f2a3a457_24 e
example : tests check_7be9f2a3a457_24 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第二十条（节选）　综合档案馆应当根据国家有关规定适时调整档案进馆范围，由档案行政管理部门报同级人民政府审定后予以公布。
报批后单项程序核对
-/
def check_9e9aaedc9ae2_20 : Rule := ⟨"综合档案馆应当根据国家有关规定适时调整档案进馆范围，由档案行政管理部门", "报", "同级人民政府", .decision, .publish, none⟩
theorem rule_9e9aaedc9ae2_20 (e : Evidence) : review check_9e9aaedc9ae2_20 e = .met ↔ inOrder check_9e9aaedc9ae2_20 e :=
  ordered_iff check_9e9aaedc9ae2_20 e
example : tests check_9e9aaedc9ae2_20 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第九条（节选）　市生态环境主管部门会同发展和改革、水务、城乡建设、农业农村等相关部门，根据本市重点水污染物排放总量控制指标，制定全市重点水污染物排放总量分解方案和削减计划，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_ef787242ea2c_9 : Rule := ⟨"市生态环境主管部门会同发展和改革、水务、城乡建设、农业农村等相关部门，根据本市重点水污染物排放总量控制指标，制定全市重点水污染物排放总量分解方案和削减计划，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_ef787242ea2c_9 (e : Evidence) : review check_ef787242ea2c_9 e = .met ↔ inOrder check_ef787242ea2c_9 e :=
  ordered_iff check_ef787242ea2c_9 e
example : tests check_ef787242ea2c_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第三十三条（节选）　市社会信用行政主管部门依照法律、法规和国家规定，负责组织编制社会信用联合奖惩清单，向社会公开征求意见，报市人民政府批准后向社会公布，
报批后单项程序核对
-/
def check_515e0fb155dc_33 : Rule := ⟨"市社会信用行政主管部门依照法律、法规和国家规定，负责组织编制社会信用联合奖惩清单，向社会公开征求意见，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_515e0fb155dc_33 (e : Evidence) : review check_515e0fb155dc_33 e = .met ↔ inOrder check_515e0fb155dc_33 e :=
  ordered_iff check_515e0fb155dc_33 e
example : tests check_515e0fb155dc_33 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第九条（节选）　市规划行政主管部门技术审查后，会同相关部门和单位报市人民政府批准后实施。
报批后单项程序核对
-/
def check_6713cf1183f8_9 : Rule := ⟨"市规划行政主管部门技术审查后，会同相关部门和单位", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_6713cf1183f8_9 (e : Evidence) : review check_6713cf1183f8_9 e = .met ↔ inOrder check_6713cf1183f8_9 e :=
  ordered_iff check_6713cf1183f8_9 e
example : tests check_6713cf1183f8_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第九条（节选）　浦口区人民政府会同市规划行政主管部门组织编制景区总体规划和详细规划，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_f727755933b9_9 : Rule := ⟨"浦口区人民政府会同市规划行政主管部门组织编制景区总体规划和详细规划，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_f727755933b9_9 (e : Evidence) : review check_f727755933b9_9 e = .met ↔ inOrder check_f727755933b9_9 e :=
  ordered_iff check_f727755933b9_9 e
example : tests check_f727755933b9_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
