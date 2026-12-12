import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第四十五条（节选）　市人民政府应当加强与重庆市渝北区人民政府的合作，协同推进川渝高竹新区污水处理工作。
层级履行核对
-/
def check_7a56283a42de_45 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "加强与重庆市渝北区人民政府的合作，协同推进川渝高竹新区污水处理工作"⟩
theorem rule_7a56283a42de_45 (e : Evidence) :
    review check_7a56283a42de_45 e = .differentLevel ↔
    (e check_7a56283a42de_45).area = .yes ∧ ∃ k, (e check_7a56283a42de_45).category = some k ∧
      k ∉ check_7a56283a42de_45.named := other_level_iff check_7a56283a42de_45 e
example : tests check_7a56283a42de_45 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第十二条（节选）　市、县级人民政府自然资源规划主管部门应当将雨水年径流总量控制率等海绵城市建设主要指标纳入城市建设用地规划条件。
层级履行核对
-/
def check_5e4999fb96d6_12 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "自然资源规划主管部门"), false, .duty, "将雨水年径流总量控制率等海绵城市建设主要指标纳入城市建设用地规划条件"⟩
theorem rule_5e4999fb96d6_12 (e : Evidence) :
    review check_5e4999fb96d6_12 e = .differentLevel ↔
    (e check_5e4999fb96d6_12).area = .yes ∧ ∃ k, (e check_5e4999fb96d6_12).category = some k ∧
      k ∉ check_5e4999fb96d6_12.named := other_level_iff check_5e4999fb96d6_12 e
example : tests check_5e4999fb96d6_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第二十四条（节选）　市、县级人民政府应当将属于政府支出责任的海绵城市建设、运行资金，纳入本级年度预算。
层级履行核对
-/
def check_5e4999fb96d6_24 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将属于政府支出责任的海绵城市建设、运行资金，纳入本级年度预算"⟩
theorem rule_5e4999fb96d6_24 (e : Evidence) :
    review check_5e4999fb96d6_24 e = .differentLevel ↔
    (e check_5e4999fb96d6_24).area = .yes ∧ ∃ k, (e check_5e4999fb96d6_24).category = some k ∧
      k ∉ check_5e4999fb96d6_24.named := other_level_iff check_5e4999fb96d6_24 e
example : tests check_5e4999fb96d6_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第五条（节选）　市、县（市、区）人民政府负责本行政区域内红色资源保护传承工作，将红色资源保护传承纳入国民经济和社会发展规划、国土空间规划；
层级职责核对
-/
def check_f9e301db3516_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内红色资源保护传承工作，将红色资源保护传承纳入国民经济和社会发展规划、国土空间规划"⟩
theorem rule_f9e301db3516_5 (e : Evidence) :
    review check_f9e301db3516_5 e = .differentLevel ↔
    (e check_f9e301db3516_5).area = .yes ∧ ∃ k, (e check_f9e301db3516_5).category = some k ∧
      k ∉ check_f9e301db3516_5.named := other_level_iff check_f9e301db3516_5 e
example : tests check_f9e301db3516_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当发挥邓小平故里、华蓥山起义、三线建设等本地红色资源优势，将红色文化纳入公共文化服务体系，推动老区精神、红岩精神、抗美援朝精神、改革开放精神、脱贫攻坚精神等传承弘扬，深化红色资源挖掘、阐释和传播，打造具有影响力和本地特色的红色文化品牌。
层级履行核对
-/
def check_f9e301db3516_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发挥邓小平故里、华蓥山起义、三线建设等本地红色资源优势，将红色文化纳入公共文化服务体系，推动老区精神、红岩精神、抗美援朝精神、改革开放精神、脱贫攻坚精神等传承弘扬，深化红色资源挖掘、阐释和传播，打造具有影响力和本地特色的红色文化品牌"⟩
theorem rule_f9e301db3516_22 (e : Evidence) :
    review check_f9e301db3516_22 e = .differentLevel ↔
    (e check_f9e301db3516_22).area = .yes ∧ ∃ k, (e check_f9e301db3516_22).category = some k ∧
      k ∉ check_f9e301db3516_22.named := other_level_iff check_f9e301db3516_22 e
example : tests check_f9e301db3516_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当依托邓小平故里历史文化遗存、华蓥山起义遗址、三线建设工业遗产等红色资源，丰富红色旅游产品供给，完善基础设施配套，打造红色旅游精品线路，推动红色资源保护传承与旅游产业融合发展。
层级履行核对
-/
def check_f9e301db3516_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托邓小平故里历史文化遗存、华蓥山起义遗址、三线建设工业遗产等红色资源，丰富红色旅游产品供给，完善基础设施配套，打造红色旅游精品线路，推动红色资源保护传承与旅游产业融合发展"⟩
theorem rule_f9e301db3516_26 (e : Evidence) :
    review check_f9e301db3516_26 e = .differentLevel ↔
    (e check_f9e301db3516_26).area = .yes ∧ ∃ k, (e check_f9e301db3516_26).category = some k ∧
      k ∉ check_f9e301db3516_26.named := other_level_iff check_f9e301db3516_26 e
example : tests check_f9e301db3516_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第五条（节选）　市、县级人民政府负责辖区内西溪河岸线保护工作，组织实施保护规划，落实属地保护责任，建立联席会议制度，统筹解决重大问题。
层级职责核对
-/
def check_35c5acb87b53_5 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "辖区内西溪河岸线保护工作，组织实施保护规划，落实属地保护责任，建立联席会议制度，统筹解决重大问题"⟩
theorem rule_35c5acb87b53_5 (e : Evidence) :
    review check_35c5acb87b53_5 e = .differentLevel ↔
    (e check_35c5acb87b53_5).area = .yes ∧ ∃ k, (e check_35c5acb87b53_5).category = some k ∧
      k ∉ check_35c5acb87b53_5.named := other_level_iff check_35c5acb87b53_5 e
example : tests check_35c5acb87b53_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第二十二条（节选）　市、县级人民政府负责建立西溪河岸线管理信息系统，组织本级自然资源规划主管部门及相关部门联动实施，对岸线保护和利用状况进行信息化动态管理，并定期评估。
层级职责核对
-/
def check_35c5acb87b53_22 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "建立西溪河岸线管理信息系统，组织本级自然资源规划主管部门及相关部门联动实施，对岸线保护和利用状况进行信息化动态管理，并定期评估"⟩
theorem rule_35c5acb87b53_22 (e : Evidence) :
    review check_35c5acb87b53_22 e = .differentLevel ↔
    (e check_35c5acb87b53_22).area = .yes ∧ ∃ k, (e check_35c5acb87b53_22).category = some k ∧
      k ∉ check_35c5acb87b53_22.named := other_level_iff check_35c5acb87b53_22 e
example : tests check_35c5acb87b53_22 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第十八条（节选）　市、县级人民政府应当安排集中式饮用水水源保护区生态补偿资金，对从事饮用水水源保护的单位和个人，根据其增加的生产成本或者创造的生态效益等因素进行合理补偿。
层级履行核对
-/
def check_6d672fd32cbf_18 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "安排集中式饮用水水源保护区生态补偿资金，对从事饮用水水源保护的单位和个人，根据其增加的生产成本或者创造的生态效益等因素进行合理补偿"⟩
theorem rule_6d672fd32cbf_18 (e : Evidence) :
    review check_6d672fd32cbf_18 e = .differentLevel ↔
    (e check_6d672fd32cbf_18).area = .yes ∧ ∃ k, (e check_6d672fd32cbf_18).category = some k ∧
      k ∉ check_6d672fd32cbf_18.named := other_level_iff check_6d672fd32cbf_18 e
example : tests check_6d672fd32cbf_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第八条（节选）　市、县级人民政府应当对保护、传承邓小平故里历史文化遗存作出突出贡献的组织和个人，给予表扬、奖励。
层级履行核对
-/
def check_23d23624f703_8 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对保护、传承邓小平故里历史文化遗存作出突出贡献的组织和个人，给予表扬、奖励"⟩
theorem rule_23d23624f703_8 (e : Evidence) :
    review check_23d23624f703_8 e = .differentLevel ↔
    (e check_23d23624f703_8).area = .yes ∧ ∃ k, (e check_23d23624f703_8).category = some k ∧
      k ∉ check_23d23624f703_8.named := other_level_iff check_23d23624f703_8 e
example : tests check_23d23624f703_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
