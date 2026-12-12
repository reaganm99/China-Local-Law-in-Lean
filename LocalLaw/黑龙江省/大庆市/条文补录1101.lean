import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第二十七条（节选）　市、县（区）人民政府及其有关主管部门应当加强对安肇新河流域内的畜禽养殖污染防治工作的组织领导，推进畜禽养殖废弃物综合利用和无害化处理。
并列两项任务
-/
def check_f29a83a2fd30_27 : Rule := ⟨"市、县（区）人民政府及其有关主管部门", "加强对安肇新河流域内的畜禽养殖污染防治工作的组织领导", "推进畜禽养殖废弃物综合利用和无害化处理", []⟩
theorem rule_f29a83a2fd30_27 (x : Record) :
    review check_f29a83a2fd30_27 x = .missing ↔ gap check_f29a83a2fd30_27 x :=
  missing_iff check_f29a83a2fd30_27 x
example : tests check_f29a83a2fd30_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第十六条（节选）　市、县（区）人民政府及其有关部门应当鼓励和支持企业等市场主体开展数据分类分级工作，提升数据治理能力。
并列两项任务
-/
def check_b7eb3b047e78_16 : Rule := ⟨"市、县（区）人民政府及其有关部门", "鼓励和支持企业等市场主体开展数据分类分级工作", "提升数据治理能力", []⟩
theorem rule_b7eb3b047e78_16 (x : Record) :
    review check_b7eb3b047e78_16 x = .missing ↔ gap check_b7eb3b047e78_16 x :=
  missing_iff check_b7eb3b047e78_16 x
example : tests check_b7eb3b047e78_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第三十五条（节选）　市、县（区）人民政府及其有关部门应当支持、引导数据企业发展，开展数据企业认定相关工作。
并列两项任务
-/
def check_b7eb3b047e78_35 : Rule := ⟨"市、县（区）人民政府及其有关部门", "支持、引导数据企业发展", "开展数据企业认定相关工作", []⟩
theorem rule_b7eb3b047e78_35 (x : Record) :
    review check_b7eb3b047e78_35 x = .missing ↔ gap check_b7eb3b047e78_35 x :=
  missing_iff check_b7eb3b047e78_35 x
example : tests check_b7eb3b047e78_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第三十六条（节选）　市、县（区）人民政府及其有关部门应当推进数据在农业生产、加工、销售、物流等各环节的应用，推进重要农产品和特色农产品全产业链大数据建设，推进种植业、畜牧业、冷水渔业、农产品加工业等领域数字技术的应用。
并列三项任务
-/
def check_b7eb3b047e78_36 : Rule := ⟨"市、县（区）人民政府及其有关部门", "推进数据在农业生产、加工、销售、物流等各环节的应用", "推进重要农产品和特色农产品全产业链大数据建设", ["推进种植业、畜牧业、冷水渔业、农产品加工业等领域数字技术的应用"]⟩
theorem rule_b7eb3b047e78_36 (x : Record) :
    review check_b7eb3b047e78_36 x = .missing ↔ gap check_b7eb3b047e78_36 x :=
  missing_iff check_b7eb3b047e78_36 x
example : tests check_b7eb3b047e78_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第三十五条（节选）　市、县（区）精神文明建设指导委员会及有关主管部门应当建立和完善相关制度，做好文明城市建设工作，推进文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动，培育精神文明建设特色品牌。
并列四项任务
-/
def check_7db97db6278d_35 : Rule := ⟨"市、县（区）精神文明建设指导委员会及有关主管部门", "建立和完善相关制度", "做好文明城市建设工作", ["推进文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动", "培育精神文明建设特色品牌"]⟩
theorem rule_7db97db6278d_35 (x : Record) :
    review check_7db97db6278d_35 x = .missing ↔ gap check_7db97db6278d_35 x :=
  missing_iff check_7db97db6278d_35 x
example : tests check_7db97db6278d_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第三十六条（节选）　市、县（区）人民政府应当建立健全文明行为促进工作目标责任制和考核制度，定期组织考核。
并列两项任务
-/
def check_7db97db6278d_36 : Rule := ⟨"市、县（区）人民政府", "建立健全文明行为促进工作目标责任制和考核制度", "定期组织考核", []⟩
theorem rule_7db97db6278d_36 (x : Record) :
    review check_7db97db6278d_36 x = .missing ↔ gap check_7db97db6278d_36 x :=
  missing_iff check_7db97db6278d_36 x
example : tests check_7db97db6278d_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第十四条（节选）　市、县（区）人民政府应当加大公共停车场建设的投入，引导多元化投资建设公共停车场。
并列两项任务
-/
def check_ca3aba27e2bb_14 : Rule := ⟨"市、县（区）人民政府", "加大公共停车场建设的投入", "引导多元化投资建设公共停车场", []⟩
theorem rule_ca3aba27e2bb_14 (x : Record) :
    review check_ca3aba27e2bb_14 x = .missing ↔ gap check_ca3aba27e2bb_14 x :=
  missing_iff check_ca3aba27e2bb_14 x
example : tests check_ca3aba27e2bb_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第十九条（节选）　市、县（区）人民政府应当加大对社会力量举办残疾人托养机构的支持力度，建立健全寄宿制托养服务、日间照料托养服务、居家服务相结合的残疾人托养服务体系，完善残疾人托养服务补贴、购买服务、评估监管、人才培养等制度。
并列三项任务
-/
def check_4df25df5a7c3_19 : Rule := ⟨"市、县（区）人民政府", "加大对社会力量举办残疾人托养机构的支持力度", "建立健全寄宿制托养服务、日间照料托养服务、居家服务相结合的残疾人托养服务体系", ["完善残疾人托养服务补贴、购买服务、评估监管、人才培养等制度"]⟩
theorem rule_4df25df5a7c3_19 (x : Record) :
    review check_4df25df5a7c3_19 x = .missing ↔ gap check_4df25df5a7c3_19 x :=
  missing_iff check_4df25df5a7c3_19 x
example : tests check_4df25df5a7c3_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第四条（节选）　市人民政府应当加强地企协作，协调解决海绵城市建设管理中的重大问题。
并列两项任务
-/
def check_bf5663d9e07e_4 : Rule := ⟨"市人民政府", "加强地企协作", "协调解决海绵城市建设管理中的重大问题", []⟩
theorem rule_bf5663d9e07e_4 (x : Record) :
    review check_bf5663d9e07e_4 x = .missing ↔ gap check_bf5663d9e07e_4 x :=
  missing_iff check_bf5663d9e07e_4 x
example : tests check_bf5663d9e07e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第七条（节选）　市、县（区）人民政府应当鼓励、支持海绵城市科学技术研究，推广应用先进适用的技术、工艺、设备和材料，发挥科学技术在海绵城市建设管理中的支撑作用。
并列三项任务
-/
def check_bf5663d9e07e_7 : Rule := ⟨"市、县（区）人民政府", "鼓励、支持海绵城市科学技术研究", "推广应用先进适用的技术、工艺、设备和材料", ["发挥科学技术在海绵城市建设管理中的支撑作用"]⟩
theorem rule_bf5663d9e07e_7 (x : Record) :
    review check_bf5663d9e07e_7 x = .missing ↔ gap check_bf5663d9e07e_7 x :=
  missing_iff check_bf5663d9e07e_7 x
example : tests check_bf5663d9e07e_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第八条（节选）　市、县（区）人民政府应当加强海绵城市建设管理专业人才队伍建设，定期开展业务培训、技术交流等活动。
并列两项任务
-/
def check_bf5663d9e07e_8 : Rule := ⟨"市、县（区）人民政府", "加强海绵城市建设管理专业人才队伍建设", "定期开展业务培训、技术交流等活动", []⟩
theorem rule_bf5663d9e07e_8 (x : Record) :
    review check_bf5663d9e07e_8 x = .missing ↔ gap check_bf5663d9e07e_8 x :=
  missing_iff check_bf5663d9e07e_8 x
example : tests check_bf5663d9e07e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第六十三条（节选）　市、县（区）人民政府应当建立健全人民调解、行业性专业性调解、行政调解、司法调解的物业管理纠纷多元解决机制，支持物业管理行业协会等有关单位和组织开展物业管理纠纷调解工作。
并列两项任务
-/
def check_cbae8a51b995_63 : Rule := ⟨"市、县（区）人民政府", "建立健全人民调解、行业性专业性调解、行政调解、司法调解的物业管理纠纷多元解决机制", "支持物业管理行业协会等有关单位和组织开展物业管理纠纷调解工作", []⟩
theorem rule_cbae8a51b995_63 (x : Record) :
    review check_cbae8a51b995_63 x = .missing ↔ gap check_cbae8a51b995_63 x :=
  missing_iff check_cbae8a51b995_63 x
example : tests check_cbae8a51b995_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
