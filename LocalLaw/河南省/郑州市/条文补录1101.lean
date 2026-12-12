import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第六条（节选）　市、县（市）、区管理专利工作的部门和有关单位应当加强专利政策法规宣传和专利知识培训工作，提高全社会的专利意识；
并列两项任务
-/
def check_9e9baa383560_6 : Rule := ⟨"市、县（市）、区管理专利工作的部门和有关单位", "加强专利政策法规宣传和专利知识培训工作", "提高全社会的专利意识", []⟩
theorem rule_9e9baa383560_6 (x : Record) :
    review check_9e9baa383560_6 x = .missing ↔ gap check_9e9baa383560_6 x :=
  missing_iff check_9e9baa383560_6 x
example : tests check_9e9baa383560_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第七条（节选）　市、县（市）、区人民政府应当设立专利专项资金，加大对专利促进和保护工作的财政支持力度。
并列两项任务
-/
def check_9e9baa383560_7 : Rule := ⟨"市、县（市）、区人民政府", "设立专利专项资金", "加大对专利促进和保护工作的财政支持力度", []⟩
theorem rule_9e9baa383560_7 (x : Record) :
    review check_9e9baa383560_7 x = .missing ↔ gap check_9e9baa383560_7 x :=
  missing_iff check_9e9baa383560_7 x
example : tests check_9e9baa383560_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第二十条（节选）　市、县（市）、区人民政府应当建立完善中药材质量追溯体系，规范中药材种植养殖及生产流通全过程管理。
并列两项任务
-/
def check_43a6e3d02a74_20 : Rule := ⟨"市、县（市）、区人民政府", "建立完善中药材质量追溯体系", "规范中药材种植养殖及生产流通全过程管理", []⟩
theorem rule_43a6e3d02a74_20 (x : Record) :
    review check_43a6e3d02a74_20 x = .missing ↔ gap check_43a6e3d02a74_20 x :=
  missing_iff check_43a6e3d02a74_20 x
example : tests check_43a6e3d02a74_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第二十九条（节选）　市、县（市）、区人民政府应当实施中医药人才战略，建立健全符合中医药特点的人才培养、使用与激励机制。
并列两项任务
-/
def check_43a6e3d02a74_29 : Rule := ⟨"市、县（市）、区人民政府", "实施中医药人才战略", "建立健全符合中医药特点的人才培养、使用与激励机制", []⟩
theorem rule_43a6e3d02a74_29 (x : Record) :
    review check_43a6e3d02a74_29 x = .missing ↔ gap check_43a6e3d02a74_29 x :=
  missing_iff check_43a6e3d02a74_29 x
example : tests check_43a6e3d02a74_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第三十九条（节选）　市、县（市）、区人民政府应当加强中医药文化传播与国内外交流，支持举办岐黄文化、针灸发展等交流活动。
并列两项任务
-/
def check_43a6e3d02a74_39 : Rule := ⟨"市、县（市）、区人民政府", "加强中医药文化传播与国内外交流", "支持举办岐黄文化、针灸发展等交流活动", []⟩
theorem rule_43a6e3d02a74_39 (x : Record) :
    review check_43a6e3d02a74_39 x = .missing ↔ gap check_43a6e3d02a74_39 x :=
  missing_iff check_43a6e3d02a74_39 x
example : tests check_43a6e3d02a74_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第四十一条（节选）　市、县（市）、区人民政府应当建立健全中医药发展协调工作机制，研究解决中医药发展中的重大问题。
并列两项任务
-/
def check_43a6e3d02a74_41 : Rule := ⟨"市、县（市）、区人民政府", "建立健全中医药发展协调工作机制", "研究解决中医药发展中的重大问题", []⟩
theorem rule_43a6e3d02a74_41 (x : Record) :
    review check_43a6e3d02a74_41 x = .missing ↔ gap check_43a6e3d02a74_41 x :=
  missing_iff check_43a6e3d02a74_41 x
example : tests check_43a6e3d02a74_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第四十五条（节选）　中医药主管部门和市场监督管理、农业农村等部门应当加强对中药材、中药饮片和中药制品的质量检验，依法查处假冒伪劣中药材、中药饮片、中药制品，保障中药材质量安全。
并列三项任务
-/
def check_43a6e3d02a74_45 : Rule := ⟨"中医药主管部门和市场监督管理、农业农村等部门", "加强对中药材、中药饮片和中药制品的质量检验", "依法查处假冒伪劣中药材、中药饮片、中药制品", ["保障中药材质量安全"]⟩
theorem rule_43a6e3d02a74_45 (x : Record) :
    review check_43a6e3d02a74_45 x = .missing ↔ gap check_43a6e3d02a74_45 x :=
  missing_iff check_43a6e3d02a74_45 x
example : tests check_43a6e3d02a74_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第三十四条（节选）　市、县（市、区）人民政府和社会保险行政部门应当采取措施，做好退休、退职人员的社会化管理服务工作。
并列两项任务
-/
def check_4f0a86bc985c_34 : Rule := ⟨"市、县（市、区）人民政府和社会保险行政部门", "采取措施", "做好退休、退职人员的社会化管理服务工作", []⟩
theorem rule_4f0a86bc985c_34 (x : Record) :
    review check_4f0a86bc985c_34 x = .missing ↔ gap check_4f0a86bc985c_34 x :=
  missing_iff check_4f0a86bc985c_34 x
example : tests check_4f0a86bc985c_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第六条（节选）　街道办事处、乡镇人民政府应当配合住房保障等有关部门，加强对住房租赁活动的监督管理。
并列两项任务
-/
def check_607d4feb01b4_6 : Rule := ⟨"街道办事处、乡镇人民政府", "配合住房保障等有关部门", "加强对住房租赁活动的监督管理", []⟩
theorem rule_607d4feb01b4_6 (x : Record) :
    review check_607d4feb01b4_6 x = .missing ↔ gap check_607d4feb01b4_6 x :=
  missing_iff check_607d4feb01b4_6 x
example : tests check_607d4feb01b4_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第二十条（节选）　住房租赁企业、房地产经纪机构应当加强对从业人员的管理，督促其诚信、规范从业。
并列两项任务
-/
def check_607d4feb01b4_20 : Rule := ⟨"住房租赁企业、房地产经纪机构", "加强对从业人员的管理", "督促其诚信、规范从业", []⟩
theorem rule_607d4feb01b4_20 (x : Record) :
    review check_607d4feb01b4_20 x = .missing ↔ gap check_607d4feb01b4_20 x :=
  missing_iff check_607d4feb01b4_20 x
example : tests check_607d4feb01b4_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第二十九条（节选）　街道办事处、乡镇人民政府应当发挥网格化管理作用，配合有关部门开展租赁住房安全巡查，协助做好住房租赁信息采集、合同备案办理、矛盾纠纷化解、住房租赁中的违法行为查处等工作。
并列三项任务
-/
def check_607d4feb01b4_29 : Rule := ⟨"街道办事处、乡镇人民政府", "发挥网格化管理作用", "配合有关部门开展租赁住房安全巡查", ["协助做好住房租赁信息采集、合同备案办理、矛盾纠纷化解、住房租赁中的违法行为查处等工作"]⟩
theorem rule_607d4feb01b4_29 (x : Record) :
    review check_607d4feb01b4_29 x = .missing ↔ gap check_607d4feb01b4_29 x :=
  missing_iff check_607d4feb01b4_29 x
example : tests check_607d4feb01b4_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第七条（节选）　市、区人民政府应当拓宽停车场建设投资渠道，引导多元化投资建设生态停车场以及停车楼、地下停车场、机械式立体停车库等集约化的停车设施。
并列两项任务
-/
def check_35b11c7e1a24_7 : Rule := ⟨"市、区人民政府", "拓宽停车场建设投资渠道", "引导多元化投资建设生态停车场以及停车楼、地下停车场、机械式立体停车库等集约化的停车设施", []⟩
theorem rule_35b11c7e1a24_7 (x : Record) :
    review check_35b11c7e1a24_7 x = .missing ↔ gap check_35b11c7e1a24_7 x :=
  missing_iff check_35b11c7e1a24_7 x
example : tests check_35b11c7e1a24_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第四十条（节选）　市场监督管理、公安机关等部门应当加强对停车收费的监督检查，依法查处违规收费行为。
并列两项任务
-/
def check_35b11c7e1a24_40 : Rule := ⟨"市场监督管理、公安机关等部门", "加强对停车收费的监督检查", "依法查处违规收费行为", []⟩
theorem rule_35b11c7e1a24_40 (x : Record) :
    review check_35b11c7e1a24_40 x = .missing ↔ gap check_35b11c7e1a24_40 x :=
  missing_iff check_35b11c7e1a24_40 x
example : tests check_35b11c7e1a24_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第三十七条（节选）　市、县（市）、区人力资源社会保障行政部门应当加强监督检查，依法查处用人单位、人力资源中介服务组织的违法行为。
并列两项任务
-/
def check_2dff372d98cb_37 : Rule := ⟨"市、县（市）、区人力资源社会保障行政部门", "加强监督检查", "依法查处用人单位、人力资源中介服务组织的违法行为", []⟩
theorem rule_2dff372d98cb_37 (x : Record) :
    review check_2dff372d98cb_37 x = .missing ↔ gap check_2dff372d98cb_37 x :=
  missing_iff check_2dff372d98cb_37 x
example : tests check_2dff372d98cb_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第二十二条（节选）　郑州市、巩义市人民政府及其有关部门应当加强双槐树遗址的科学研究和阐释，支持高等院校、科研机构和专家学者等深入挖掘遗址的文化内涵和时代价值。
并列两项任务
-/
def check_999762774db8_22 : Rule := ⟨"郑州市、巩义市人民政府及其有关部门", "加强双槐树遗址的科学研究和阐释", "支持高等院校、科研机构和专家学者等深入挖掘遗址的文化内涵和时代价值", []⟩
theorem rule_999762774db8_22 (x : Record) :
    review check_999762774db8_22 x = .missing ↔ gap check_999762774db8_22 x :=
  missing_iff check_999762774db8_22 x
example : tests check_999762774db8_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第二十三条（节选）　郑州市、巩义市人民政府应当加强双槐树遗址考古成果的开放共享和公共宣传，促进文化遗产间的交流互鉴、协同发展。
并列两项任务
-/
def check_999762774db8_23 : Rule := ⟨"郑州市、巩义市人民政府", "加强双槐树遗址考古成果的开放共享和公共宣传", "促进文化遗产间的交流互鉴、协同发展", []⟩
theorem rule_999762774db8_23 (x : Record) :
    review check_999762774db8_23 x = .missing ↔ gap check_999762774db8_23 x :=
  missing_iff check_999762774db8_23 x
example : tests check_999762774db8_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第二十五条（节选）　区县（市）古树名木主管部门应当建立健全古树名木及古树后备资源的日常巡查制度，明确巡查责任人、责任区域、巡查要求、记录台账等事项；
并列两项任务
-/
def check_c7ab1e3d7b23_25 : Rule := ⟨"区县（市）古树名木主管部门", "建立健全古树名木及古树后备资源的日常巡查制度", "明确巡查责任人、责任区域、巡查要求、记录台账等事项", []⟩
theorem rule_c7ab1e3d7b23_25 (x : Record) :
    review check_c7ab1e3d7b23_25 x = .missing ↔ gap check_c7ab1e3d7b23_25 x :=
  missing_iff check_c7ab1e3d7b23_25 x
example : tests check_c7ab1e3d7b23_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第十条（节选）　市、县（市）、上街区人民政府应当建立城市体检评估制度，定期组织开展城市体检工作。
并列两项任务
-/
def check_acfc08276f16_10 : Rule := ⟨"市、县（市）、上街区人民政府", "建立城市体检评估制度", "定期组织开展城市体检工作", []⟩
theorem rule_acfc08276f16_10 (x : Record) :
    review check_acfc08276f16_10 x = .missing ↔ gap check_acfc08276f16_10 x :=
  missing_iff check_acfc08276f16_10 x
example : tests check_acfc08276f16_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第八条（节选）　市、县（市）、区人民政府应当推进生态治理，加强防护林带和城市园林绿化建设，提高绿化水平，扩大水域面积，改善大气环境质量。
并列五项任务
-/
def check_9879d3c21ec6_8 : Rule := ⟨"市、县（市）、区人民政府", "推进生态治理", "加强防护林带和城市园林绿化建设", ["提高绿化水平", "扩大水域面积", "改善大气环境质量"]⟩
theorem rule_9879d3c21ec6_8 (x : Record) :
    review check_9879d3c21ec6_8 x = .missing ↔ gap check_9879d3c21ec6_8 x :=
  missing_iff check_9879d3c21ec6_8 x
example : tests check_9879d3c21ec6_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第十九条（节选）　市、县（市）、区人民政府应当推动生态工业园区建设，鼓励和引导工业企业入驻相应工业园区。
并列两项任务
-/
def check_9879d3c21ec6_19 : Rule := ⟨"市、县（市）、区人民政府", "推动生态工业园区建设", "鼓励和引导工业企业入驻相应工业园区", []⟩
theorem rule_9879d3c21ec6_19 (x : Record) :
    review check_9879d3c21ec6_19 x = .missing ↔ gap check_9879d3c21ec6_19 x :=
  missing_iff check_9879d3c21ec6_19 x
example : tests check_9879d3c21ec6_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第五条（节选）　市、县（市）、区人民政府应当建立家庭教育工作联席会议制度，研究家庭教育促进工作中的重大事项，推动家庭、学校、社会形成家庭教育合力。
并列三项任务
-/
def check_b447e5185fd3_5 : Rule := ⟨"市、县（市）、区人民政府", "建立家庭教育工作联席会议制度", "研究家庭教育促进工作中的重大事项", ["推动家庭、学校、社会形成家庭教育合力"]⟩
theorem rule_b447e5185fd3_5 (x : Record) :
    review check_b447e5185fd3_5 x = .missing ↔ gap check_b447e5185fd3_5 x :=
  missing_iff check_b447e5185fd3_5 x
example : tests check_b447e5185fd3_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第二十九条（节选）　城镇集体企业的工会委员会应当支持和组织职工参加民主管理、民主监督，维护职工选举和罢免管理人员、决定经营管理的重大问题的权力。
并列两项任务
-/
def check_f4fa7755f77a_29 : Rule := ⟨"城镇集体企业的工会委员会", "支持和组织职工参加民主管理、民主监督", "维护职工选举和罢免管理人员、决定经营管理的重大问题的权力", []⟩
theorem rule_f4fa7755f77a_29 (x : Record) :
    review check_f4fa7755f77a_29 x = .missing ↔ gap check_f4fa7755f77a_29 x :=
  missing_iff check_f4fa7755f77a_29 x
example : tests check_f4fa7755f77a_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第十九条（节选）　嵩山历史建筑保护管理机构和管理组织应当建立健全文物安全管理制度，制定火灾、水灾、地震等灾害发生时的应急措施。
并列两项任务
-/
def check_77057484193a_19 : Rule := ⟨"嵩山历史建筑保护管理机构和管理组织", "建立健全文物安全管理制度", "制定火灾、水灾、地震等灾害发生时的应急措施", []⟩
theorem rule_77057484193a_19 (x : Record) :
    review check_77057484193a_19 x = .missing ↔ gap check_77057484193a_19 x :=
  missing_iff check_77057484193a_19 x
example : tests check_77057484193a_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第十九条（节选）　城乡建设行政主管部门和其他有关部门应当明确工程质量监督的内容和程序，健全建设工程质量监督管理体系和责任追溯制度。
并列两项任务
-/
def check_3cff60a6dfe5_19 : Rule := ⟨"城乡建设行政主管部门和其他有关部门", "明确工程质量监督的内容和程序", "健全建设工程质量监督管理体系和责任追溯制度", []⟩
theorem rule_3cff60a6dfe5_19 (x : Record) :
    review check_3cff60a6dfe5_19 x = .missing ↔ gap check_3cff60a6dfe5_19 x :=
  missing_iff check_3cff60a6dfe5_19 x
example : tests check_3cff60a6dfe5_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强建设工程施工安全领导，完善施工安全监督体系，建立健全安全生产工作协调机制。
并列三项任务
-/
def check_679eae8673c3_4 : Rule := ⟨"市、县（市、区）人民政府", "加强建设工程施工安全领导", "完善施工安全监督体系", ["建立健全安全生产工作协调机制"]⟩
theorem rule_679eae8673c3_4 (x : Record) :
    review check_679eae8673c3_4 x = .missing ↔ gap check_679eae8673c3_4 x :=
  missing_iff check_679eae8673c3_4 x
example : tests check_679eae8673c3_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第五条（节选）　市、县（市）、区人民政府应当加强房屋使用安全管理工作的组织领导，统筹协调房屋使用安全中的重大事项，建立健全房屋使用安全突发重大事件应急处置机制。
并列三项任务
-/
def check_46296775661d_5 : Rule := ⟨"市、县（市）、区人民政府", "加强房屋使用安全管理工作的组织领导", "统筹协调房屋使用安全中的重大事项", ["建立健全房屋使用安全突发重大事件应急处置机制"]⟩
theorem rule_46296775661d_5 (x : Record) :
    review check_46296775661d_5 x = .missing ↔ gap check_46296775661d_5 x :=
  missing_iff check_46296775661d_5 x
example : tests check_46296775661d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第七条（节选）　房屋安全鉴定、装饰装修、物业管理等行业协会应当加强行业自律，协助有关部门和单位做好房屋使用安全管理工作，接受社会监督。
并列三项任务
-/
def check_46296775661d_7 : Rule := ⟨"房屋安全鉴定、装饰装修、物业管理等行业协会", "加强行业自律", "协助有关部门和单位做好房屋使用安全管理工作", ["接受社会监督"]⟩
theorem rule_46296775661d_7 (x : Record) :
    review check_46296775661d_7 x = .missing ↔ gap check_46296775661d_7 x :=
  missing_iff check_46296775661d_7 x
example : tests check_46296775661d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第三十九条（节选）　县（市）、区城乡建设部门应当加强农村建筑工匠的技能培训，提高建筑工匠专业技术水平，提升农村房屋建筑质量。
并列三项任务
-/
def check_46296775661d_39 : Rule := ⟨"县（市）、区城乡建设部门", "加强农村建筑工匠的技能培训", "提高建筑工匠专业技术水平", ["提升农村房屋建筑质量"]⟩
theorem rule_46296775661d_39 (x : Record) :
    review check_46296775661d_39 x = .missing ↔ gap check_46296775661d_39 x :=
  missing_iff check_46296775661d_39 x
example : tests check_46296775661d_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第三十七条（节选）　市、县（市、区）人民政府及有关行政主管部门应当实行行政执法责任制，改进行政执法方式，规范执法行为，推进文明执法，提高执法效能。
并列五项任务
-/
def check_e743afd45c70_37 : Rule := ⟨"市、县（市、区）人民政府及有关行政主管部门", "实行行政执法责任制", "改进行政执法方式", ["规范执法行为", "推进文明执法", "提高执法效能"]⟩
theorem rule_e743afd45c70_37 (x : Record) :
    review check_e743afd45c70_37 x = .missing ↔ gap check_e743afd45c70_37 x :=
  missing_iff check_e743afd45c70_37 x
example : tests check_e743afd45c70_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第七条（节选）　市、县（市）、区人民政府及有关部门应当采取多种形式，组织开展极端天气应对法律法规宣传教育，普及极端天气应对知识，提高公众风险防范意识和避灾能力。
并列四项任务
-/
def check_9eb365395497_7 : Rule := ⟨"市、县（市）、区人民政府及有关部门", "采取多种形式", "组织开展极端天气应对法律法规宣传教育", ["普及极端天气应对知识", "提高公众风险防范意识和避灾能力"]⟩
theorem rule_9eb365395497_7 (x : Record) :
    review check_9eb365395497_7 x = .missing ↔ gap check_9eb365395497_7 x :=
  missing_iff check_9eb365395497_7 x
example : tests check_9eb365395497_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第十四条（节选）　市、县（市）、区人民政府应当加强天气雷达、自动气象站、地基遥感垂直观测等气象监测系统建设，提高气象监测设施覆盖率。
并列两项任务
-/
def check_9eb365395497_14 : Rule := ⟨"市、县（市）、区人民政府", "加强天气雷达、自动气象站、地基遥感垂直观测等气象监测系统建设", "提高气象监测设施覆盖率", []⟩
theorem rule_9eb365395497_14 (x : Record) :
    review check_9eb365395497_14 x = .missing ↔ gap check_9eb365395497_14 x :=
  missing_iff check_9eb365395497_14 x
example : tests check_9eb365395497_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第十六条（节选）　市、县（市）气象主管机构应当加强互联网、云计算、大数据、人工智能等现代技术手段在极端天气应对工作中的研究和应用，提高预报预警的精准度、时效性和科学性。
并列两项任务
-/
def check_9eb365395497_16 : Rule := ⟨"市、县（市）气象主管机构", "加强互联网、云计算、大数据、人工智能等现代技术手段在极端天气应对工作中的研究和应用", "提高预报预警的精准度、时效性和科学性", []⟩
theorem rule_9eb365395497_16 (x : Record) :
    review check_9eb365395497_16 x = .missing ↔ gap check_9eb365395497_16 x :=
  missing_iff check_9eb365395497_16 x
example : tests check_9eb365395497_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第四条（节选）　国家机关、社会团体、企业事业单位、村（居）民委员会及其他组织应当积极开展殡葬改革的宣传工作，教育和引导公民破除丧葬陋俗。
并列两项任务
-/
def check_4793a41b5594_4 : Rule := ⟨"国家机关、社会团体、企业事业单位、村（居）民委员会及其他组织", "积极开展殡葬改革的宣传工作", "教育和引导公民破除丧葬陋俗", []⟩
theorem rule_4793a41b5594_4 (x : Record) :
    review check_4793a41b5594_4 x = .missing ↔ gap check_4793a41b5594_4 x :=
  missing_iff check_4793a41b5594_4 x
example : tests check_4793a41b5594_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第九条（节选）　市、县（市）、区人民政府及其有关部门应当推进消防数据应用平台建设，实行全时段、可视化的消防安全监测、评估和预警。
并列两项任务
-/
def check_7c90de807578_9 : Rule := ⟨"市、县（市）、区人民政府及其有关部门", "推进消防数据应用平台建设", "实行全时段、可视化的消防安全监测、评估和预警", []⟩
theorem rule_7c90de807578_9 (x : Record) :
    review check_7c90de807578_9 x = .missing ↔ gap check_7c90de807578_9 x :=
  missing_iff check_7c90de807578_9 x
example : tests check_7c90de807578_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第二十四条（节选）　有关单位应当配合制定灭火救援预案，参与灭火救援演练。
并列两项任务
-/
def check_7c90de807578_24 : Rule := ⟨"有关单位", "配合制定灭火救援预案", "参与灭火救援演练", []⟩
theorem rule_7c90de807578_24 (x : Record) :
    review check_7c90de807578_24 x = .missing ↔ gap check_7c90de807578_24 x :=
  missing_iff check_7c90de807578_24 x
example : tests check_7c90de807578_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第七条（节选）　市人民政府和沿黄河区域县（市、区）人民政府应当组织湿地保护管理部门和有关部门建立健全黄河湿地保护联席会议制度，研究、协调涉及黄河湿地保护的重大事项及相关工作。
并列两项任务
-/
def check_2f7b9219ebfa_7 : Rule := ⟨"市人民政府和沿黄河区域县（市、区）人民政府", "组织湿地保护管理部门和有关部门建立健全黄河湿地保护联席会议制度", "研究、协调涉及黄河湿地保护的重大事项及相关工作", []⟩
theorem rule_2f7b9219ebfa_7 (x : Record) :
    review check_2f7b9219ebfa_7 x = .missing ↔ gap check_2f7b9219ebfa_7 x :=
  missing_iff check_2f7b9219ebfa_7 x
example : tests check_2f7b9219ebfa_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第六条（节选）　市、县（市）、区科学技术协会应当组织所属学会、协会、研究会及科技人员，开展日常性、群众性科普活动，参与制订科普工作规划、计划。
并列三项任务
-/
def check_0ed205d25778_6 : Rule := ⟨"市、县（市）、区科学技术协会", "组织所属学会、协会、研究会及科技人员", "开展日常性、群众性科普活动", ["参与制订科普工作规划、计划"]⟩
theorem rule_0ed205d25778_6 (x : Record) :
    review check_0ed205d25778_6 x = .missing ↔ gap check_0ed205d25778_6 x :=
  missing_iff check_0ed205d25778_6 x
example : tests check_0ed205d25778_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第二十条（节选）　计划生育、卫生、医疗等部门和单位应当宣传优生优育、疾病防治、健康保健等知识，定期组织医务人员开展医疗保健咨询及其他科普活动。
并列两项任务
-/
def check_0ed205d25778_20 : Rule := ⟨"计划生育、卫生、医疗等部门和单位", "宣传优生优育、疾病防治、健康保健等知识", "定期组织医务人员开展医疗保健咨询及其他科普活动", []⟩
theorem rule_0ed205d25778_20 (x : Record) :
    review check_0ed205d25778_20 x = .missing ↔ gap check_0ed205d25778_20 x :=
  missing_iff check_0ed205d25778_20 x
example : tests check_0ed205d25778_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第四十条（节选）　市、贾鲁河流域县级人民政府应当制定突发生态环境事件应急预案并按照规定备案，做好突发水污染事故的应急准备、应急处置和事后恢复等工作。
并列两项任务
-/
def check_630ed554cab9_40 : Rule := ⟨"市、贾鲁河流域县级人民政府", "制定突发生态环境事件应急预案并按照规定备案", "做好突发水污染事故的应急准备、应急处置和事后恢复等工作", []⟩
theorem rule_630ed554cab9_40 (x : Record) :
    review check_630ed554cab9_40 x = .missing ↔ gap check_630ed554cab9_40 x :=
  missing_iff check_630ed554cab9_40 x
example : tests check_630ed554cab9_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第四十一条（节选）　市、贾鲁河流域县级人民政府水行政主管部门应当加强贾鲁河流域控制性水工程、标准化堤防等防洪工程建设及其质量监督管理，实施病险水库除险加固和山洪、泥石流灾害防治；
并列两项任务
-/
def check_630ed554cab9_41 : Rule := ⟨"市、贾鲁河流域县级人民政府水行政主管部门", "加强贾鲁河流域控制性水工程、标准化堤防等防洪工程建设及其质量监督管理", "实施病险水库除险加固和山洪、泥石流灾害防治", []⟩
theorem rule_630ed554cab9_41 (x : Record) :
    review check_630ed554cab9_41 x = .missing ↔ gap check_630ed554cab9_41 x :=
  missing_iff check_630ed554cab9_41 x
example : tests check_630ed554cab9_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第十四条（节选）　人民团体、国有企事业单位应当完善民主管理、民主监督制约机制，健全和规范财务监督管理制度。
并列两项任务
-/
def check_16219c7d61df_14 : Rule := ⟨"人民团体、国有企事业单位", "完善民主管理、民主监督制约机制", "健全和规范财务监督管理制度", []⟩
theorem rule_16219c7d61df_14 (x : Record) :
    review check_16219c7d61df_14 x = .missing ↔ gap check_16219c7d61df_14 x :=
  missing_iff check_16219c7d61df_14 x
example : tests check_16219c7d61df_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第十七条（节选）　网格联动部门应当安排专门人员落实履职清单，加强工作监督。
并列两项任务
-/
def check_a143e5bd4fff_17 : Rule := ⟨"网格联动部门", "安排专门人员落实履职清单", "加强工作监督", []⟩
theorem rule_a143e5bd4fff_17 (x : Record) :
    review check_a143e5bd4fff_17 x = .missing ↔ gap check_a143e5bd4fff_17 x :=
  missing_iff check_a143e5bd4fff_17 x
example : tests check_a143e5bd4fff_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第三十六条（节选）　市、县（市）、区社会治理综合协调机构应当建立健全网格化服务管理人员培训机制，统筹相关部门常态化开展专业技能和业务培训，提高网格化服务管理能力和水平。
并列三项任务
-/
def check_a143e5bd4fff_36 : Rule := ⟨"市、县（市）、区社会治理综合协调机构", "建立健全网格化服务管理人员培训机制", "统筹相关部门常态化开展专业技能和业务培训", ["提高网格化服务管理能力和水平"]⟩
theorem rule_a143e5bd4fff_36 (x : Record) :
    review check_a143e5bd4fff_36 x = .missing ↔ gap check_a143e5bd4fff_36 x :=
  missing_iff check_a143e5bd4fff_36 x
example : tests check_a143e5bd4fff_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
