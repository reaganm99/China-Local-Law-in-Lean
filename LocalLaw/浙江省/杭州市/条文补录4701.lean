import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第十九条（节选）　区、县（市）人民政府应当制定乡村地区生活污水治理专项规划和年度计划，根据区域位置、人口规模等因素，因地制宜采用集中处理、户用污水处理或者纳入城镇生活污水处理系统的方式，推进农村生活污水治理全覆盖。
层级履行核对
-/
def check_b5495c42a799_19 : Rule :=
  ⟨"区、县（市）人民政府", [.countyCity, .county, .district], none, false, .duty, "制定乡村地区生活污水治理专项规划和年度计划，根据区域位置、人口规模等因素，因地制宜采用集中处理、户用污水处理或者纳入城镇生活污水处理系统的方式，推进农村生活污水治理全覆盖"⟩
theorem rule_b5495c42a799_19 (e : Evidence) :
    review check_b5495c42a799_19 e = .differentLevel ↔
    (e check_b5495c42a799_19).area = .yes ∧ ∃ k, (e check_b5495c42a799_19).category = some k ∧
      k ∉ check_b5495c42a799_19.named := other_level_iff check_b5495c42a799_19 e
example : tests check_b5495c42a799_19 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第九条（节选）　区、县（市）人民政府应当按照农村公路功能定位，结合地区发展需要，将农村公路建设与美丽乡村、乡村旅游设施建设相融合，实行农村公路与特色产业、特色园区、乡村旅游等一体化开发。
层级履行核对
-/
def check_70255d153d62_9 : Rule :=
  ⟨"区、县（市）人民政府", [.countyCity, .county, .district], none, false, .duty, "按照农村公路功能定位，结合地区发展需要，将农村公路建设与美丽乡村、乡村旅游设施建设相融合，实行农村公路与特色产业、特色园区、乡村旅游等一体化开发"⟩
theorem rule_70255d153d62_9 (e : Evidence) :
    review check_70255d153d62_9 e = .differentLevel ↔
    (e check_70255d153d62_9).area = .yes ∧ ∃ k, (e check_70255d153d62_9).category = some k ∧
      k ∉ check_70255d153d62_9.named := other_level_iff check_70255d153d62_9 e
example : tests check_70255d153d62_9 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第十条（节选）　市、县（市）人民政府应当把城市建设用地近期规划和土地利用年度计划的执行情况列为国民经济和社会发展计划执行情况的内容，向同级人民代表大会报告。
层级履行核对
-/
def check_05bb26118c4f_10 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "把城市建设用地近期规划和土地利用年度计划的执行情况列为国民经济和社会发展计划执行情况的内容，向同级人民代表大会报告"⟩
theorem rule_05bb26118c4f_10 (e : Evidence) :
    review check_05bb26118c4f_10 e = .differentLevel ↔
    (e check_05bb26118c4f_10).area = .yes ∧ ∃ k, (e check_05bb26118c4f_10).category = some k ∧
      k ∉ check_05bb26118c4f_10.named := other_level_iff check_05bb26118c4f_10 e
example : tests check_05bb26118c4f_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第九条（节选）　市、区、县（市）人民政府及其有关部门应当制定、完善促进安全生产科技发展的扶持政策，落实安全生产科研经费，鼓励和支持高等院校、科研机构、中介机构、生产经营单位开展安全生产科学技术、管理模式的研究、开发、推广和应用，培养安全生产科技人才。
层级履行核对
-/
def check_818fff0eb814_9 : Rule :=
  ⟨"市、区、县（市）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "制定、完善促进安全生产科技发展的扶持政策，落实安全生产科研经费，鼓励和支持高等院校、科研机构、中介机构、生产经营单位开展安全生产科学技术、管理模式的研究、开发、推广和应用，培养安全生产科技人才"⟩
theorem rule_818fff0eb814_9 (e : Evidence) :
    review check_818fff0eb814_9 e = .differentLevel ↔
    (e check_818fff0eb814_9).area = .yes ∧ ∃ k, (e check_818fff0eb814_9).category = some k ∧
      k ∉ check_818fff0eb814_9.named := other_level_iff check_818fff0eb814_9 e
example : tests check_818fff0eb814_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第二十八条（节选）　市人民政府应当发挥中国（杭州）跨境电子商务综合试验区、中国（浙江）自由贸易试验区杭州片区、综合保税区、国家特色服务出口基地等数字贸易平台的引领示范作用，对标高标准国际经贸规则，推动制定和实施数据跨境流动及存储、数字产品非歧视性待遇、数字产品版权保护、新兴数字技术等方面的规则，稳步扩大数字贸易制度型开放，促进数字贸易新业态新模式健康持续创新发展。
层级履行核对
-/
def check_eb661f87f076_28 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "发挥中国（杭州）跨境电子商务综合试验区、中国（浙江）自由贸易试验区杭州片区、综合保税区、国家特色服务出口基地等数字贸易平台的引领示范作用，对标高标准国际经贸规则，推动制定和实施数据跨境流动及存储、数字产品非歧视性待遇、数字产品版权保护、新兴数字技术等方面的规则，稳步扩大数字贸易制度型开放，促进数字贸易新业态新模式健康持续创新发展"⟩
theorem rule_eb661f87f076_28 (e : Evidence) :
    review check_eb661f87f076_28 e = .differentLevel ↔
    (e check_eb661f87f076_28).area = .yes ∧ ∃ k, (e check_eb661f87f076_28).category = some k ∧
      k ∉ check_eb661f87f076_28.named := other_level_iff check_eb661f87f076_28 e
example : tests check_eb661f87f076_28 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第八条（节选）　区、县（市）人民政府应当按照城乡统筹的原则，依据燃气发展规划、燃气专项规划协调推进本行政区域内燃气管网、抢修服务网点和瓶装燃气供应站点建设。
层级履行核对
-/
def check_3538b5e4481e_8 : Rule :=
  ⟨"区、县（市）人民政府", [.countyCity, .county, .district], none, false, .duty, "按照城乡统筹的原则，依据燃气发展规划、燃气专项规划协调推进本行政区域内燃气管网、抢修服务网点和瓶装燃气供应站点建设"⟩
theorem rule_3538b5e4481e_8 (e : Evidence) :
    review check_3538b5e4481e_8 e = .differentLevel ↔
    (e check_3538b5e4481e_8).area = .yes ∧ ∃ k, (e check_3538b5e4481e_8).category = some k ∧
      k ∉ check_3538b5e4481e_8.named := other_level_iff check_3538b5e4481e_8 e
example : tests check_3538b5e4481e_8 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第十四条（节选）　市人民政府应当根据生态保护的目标、投入、成效和区域间经济社会发展水平等因素，通过财政转移支付、区域协作等方式，建立公平公正、权责一致、奖惩和生态保护目标完成情况相适应的钱塘江及两岸区域生态保护补偿机制。
层级履行核对
-/
def check_151e28daca59_14 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "根据生态保护的目标、投入、成效和区域间经济社会发展水平等因素，通过财政转移支付、区域协作等方式，建立公平公正、权责一致、奖惩和生态保护目标完成情况相适应的钱塘江及两岸区域生态保护补偿机制"⟩
theorem rule_151e28daca59_14 (e : Evidence) :
    review check_151e28daca59_14 e = .differentLevel ↔
    (e check_151e28daca59_14).area = .yes ∧ ∃ k, (e check_151e28daca59_14).category = some k ∧
      k ∉ check_151e28daca59_14.named := other_level_iff check_151e28daca59_14 e
example : tests check_151e28daca59_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
