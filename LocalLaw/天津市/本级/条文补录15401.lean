import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第四条（节选）　下列不动产权利，依照国家和本市有关规定办理登记：(一)集体土地所有权；(二)房屋等建筑物、构筑物所有权；(三)森林、林木所有权；(四)耕地、林地、草地等土地承包经营权；(五)建设用地使用权；(六)宅基地使用权；(七)海域使用权；(八)地役权；(九)抵押权；(十)法律规定需要登记的其他不动产权利。
连续编号分项核对·列举事项的分项归属
-/
def check_33d26e8efb13_4 : Rule :=
  ⟨"下列不动产权利，依照国家和本市有关规定办理登记：", .candidate, ["集体土地所有权", "房屋等建筑物、构筑物所有权", "森林、林木所有权", "耕地、林地、草地等土地承包经营权", "建设用地使用权", "宅基地使用权", "海域使用权", "地役权", "抵押权", "法律规定需要登记的其他不动产权利"]⟩
theorem rule_33d26e8efb13_4 (e : Evidence) :
    confirmed check_33d26e8efb13_4 e = true ↔ e.sameCase = true ∧ e.common check_33d26e8efb13_4.head = .yes ∧
      (∃ s ∈ check_33d26e8efb13_4.items, matched check_33d26e8efb13_4 e s = true) ∧
      (requiresAll check_33d26e8efb13_4.mode = true → ∀ s ∈ check_33d26e8efb13_4.items, accounted check_33d26e8efb13_4 e s = true) :=
  confirmed_iff check_33d26e8efb13_4 e
set_option maxRecDepth 4096 in
example : tests check_33d26e8efb13_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第二十条（节选）　不动产登记簿应当记载下列事项：(一)不动产的坐落、编码、界址、空间界限、面积、用途等自然状况；(二)不动产权利人的姓名或者名称；(三)不动产权利的类型、内容、来源、期限、权利变化等权属状况；(四)预告登记、异议登记、查封登记等不动产权利被限制或者提示的事项；(五)不动产权属证书或者不动产登记证明换发、补发等事项；(六)不动产登记日期；(七)其他相关事项。
连续编号分项核对·列举事项的分项归属
-/
def check_33d26e8efb13_20 : Rule :=
  ⟨"不动产登记簿应当记载下列事项：", .candidate, ["不动产的坐落、编码、界址、空间界限、面积、用途等自然状况", "不动产权利人的姓名或者名称", "不动产权利的类型、内容、来源、期限、权利变化等权属状况", "预告登记、异议登记、查封登记等不动产权利被限制或者提示的事项", "不动产权属证书或者不动产登记证明换发、补发等事项", "不动产登记日期", "其他相关事项"]⟩
theorem rule_33d26e8efb13_20 (e : Evidence) :
    confirmed check_33d26e8efb13_20 e = true ↔ e.sameCase = true ∧ e.common check_33d26e8efb13_20.head = .yes ∧
      (∃ s ∈ check_33d26e8efb13_20.items, matched check_33d26e8efb13_20 e s = true) ∧
      (requiresAll check_33d26e8efb13_20.mode = true → ∀ s ∈ check_33d26e8efb13_20.items, accounted check_33d26e8efb13_20 e s = true) :=
  confirmed_iff check_33d26e8efb13_20 e
set_option maxRecDepth 4096 in
example : tests check_33d26e8efb13_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第二十八条（节选）　因下列情形导致不动产权利转移的，当事人可以申请转移登记：(一)买卖、互换、赠与不动产的；(二)以不动产作价出资或者入股的；(三)法人或者其他组织因合并、分立等原因导致不动产权利发生转移的；(四)不动产分割、合并导致权利发生转移的；(五)继承、接受遗赠导致不动产权利发生转移的；(六)共有人增加或者减少以及共有不动产份额变化的；(七)因人民法院、仲裁委员会生效的法律文书或者人民政府生效的决定导致不动产权利发生转移的；(八)因主债权转移导致不动产抵押权转移的；(九)因需役地不动产权利转移导致地役权转移的；(十)法律、法规规定的其他不动产权利转移的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_33d26e8efb13_28 : Rule :=
  ⟨"因下列情形导致不动产权利转移的，当事人可以申请转移登记：", .candidate, ["买卖、互换、赠与不动产的", "以不动产作价出资或者入股的", "法人或者其他组织因合并、分立等原因导致不动产权利发生转移的", "不动产分割、合并导致权利发生转移的", "继承、接受遗赠导致不动产权利发生转移的", "共有人增加或者减少以及共有不动产份额变化的", "因人民法院、仲裁委员会生效的法律文书或者人民政府生效的决定导致不动产权利发生转移的", "因主债权转移导致不动产抵押权转移的", "因需役地不动产权利转移导致地役权转移的", "法律、法规规定的其他不动产权利转移的情形"]⟩
theorem rule_33d26e8efb13_28 (e : Evidence) :
    confirmed check_33d26e8efb13_28 e = true ↔ e.sameCase = true ∧ e.common check_33d26e8efb13_28.head = .yes ∧
      (∃ s ∈ check_33d26e8efb13_28.items, matched check_33d26e8efb13_28 e s = true) ∧
      (requiresAll check_33d26e8efb13_28.mode = true → ∀ s ∈ check_33d26e8efb13_28.items, accounted check_33d26e8efb13_28 e s = true) :=
  confirmed_iff check_33d26e8efb13_28 e
set_option maxRecDepth 4096 in
example : tests check_33d26e8efb13_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第三十三条（节选）　申请国有建设用地使用权及房屋所有权不动产首次登记的，应当提交本条例第十二条规定的材料和下列材料：(一)建设工程规划许可证和规划验收合格的材料；(二)建设工程竣工验收合格证明材料；(三)地名证明文件；(四)房地产调查或者测绘报告；(五)相关税费缴纳凭证；(六)其他必要材料。
连续编号分项核对·列举事项的分项归属
-/
def check_33d26e8efb13_33 : Rule :=
  ⟨"申请国有建设用地使用权及房屋所有权不动产首次登记的，应当提交本条例第十二条规定的材料和下列材料：", .candidate, ["建设工程规划许可证和规划验收合格的材料", "建设工程竣工验收合格证明材料", "地名证明文件", "房地产调查或者测绘报告", "相关税费缴纳凭证", "其他必要材料"]⟩
theorem rule_33d26e8efb13_33 (e : Evidence) :
    confirmed check_33d26e8efb13_33 e = true ↔ e.sameCase = true ∧ e.common check_33d26e8efb13_33.head = .yes ∧
      (∃ s ∈ check_33d26e8efb13_33.items, matched check_33d26e8efb13_33 e s = true) ∧
      (requiresAll check_33d26e8efb13_33.mode = true → ∀ s ∈ check_33d26e8efb13_33.items, accounted check_33d26e8efb13_33 e s = true) :=
  confirmed_iff check_33d26e8efb13_33 e
set_option maxRecDepth 4096 in
example : tests check_33d26e8efb13_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第九条（节选）　专业技术人员和管理人员接受继续教育，以参加本单位、本行业组织的学习和有计划、有考核的自学活动为主，也可以根据单位的需要和可能通过以下形式进行：（一）参加进修班、培训班和研修班；（二）到教学、科研、生产单位进修；（三）参加国内外学术会议和学术讲座；（四）出国、出境进修、考察、培训；（五）通过公众传播媒体和互联网接受远程教育；（六）参加其他形式的继续教育活动。
连续编号分项核对·列举事项的分项归属
-/
def check_3045d1dfb912_9 : Rule :=
  ⟨"专业技术人员和管理人员接受继续教育，以参加本单位、本行业组织的学习和有计划、有考核的自学活动为主，也可以根据单位的需要和可能通过以下形式进行：", .candidate, ["参加进修班、培训班和研修班", "到教学、科研、生产单位进修", "参加国内外学术会议和学术讲座", "出国、出境进修、考察、培训", "通过公众传播媒体和互联网接受远程教育", "参加其他形式的继续教育活动"]⟩
theorem rule_3045d1dfb912_9 (e : Evidence) :
    confirmed check_3045d1dfb912_9 e = true ↔ e.sameCase = true ∧ e.common check_3045d1dfb912_9.head = .yes ∧
      (∃ s ∈ check_3045d1dfb912_9.items, matched check_3045d1dfb912_9 e s = true) ∧
      (requiresAll check_3045d1dfb912_9.mode = true → ∀ s ∈ check_3045d1dfb912_9.items, accounted check_3045d1dfb912_9 e s = true) :=
  confirmed_iff check_3045d1dfb912_9 e
set_option maxRecDepth 4096 in
example : tests check_3045d1dfb912_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第十五条（节选）　有下列情形之一，且具备适宜天气条件的，经飞行管制部门批准，气象主管机构可以适时组织开展人工影响天气作业：（一）局部地区出现干旱征兆，预测旱情将会加重；（二）水库蓄水严重不足；（三）预测将出现冰雹天气；（四）发生森林火灾或者长期处于高森林火险时段；（五）全市性重大活动的保障需要；（六）重大生态建设工程等重要生态系统保护和修复的需要;（七）其他需要人工影响天气作业的情形。
连续编号分项核对·择一事由的触发
-/
def check_f6cb13ad1e55_15 : Rule :=
  ⟨"有下列情形之一，且具备适宜天气条件的，经飞行管制部门批准，气象主管机构可以适时组织开展人工影响天气作业：", .reason, ["局部地区出现干旱征兆，预测旱情将会加重", "水库蓄水严重不足", "预测将出现冰雹天气", "发生森林火灾或者长期处于高森林火险时段", "全市性重大活动的保障需要", "重大生态建设工程等重要生态系统保护和修复的需要", "其他需要人工影响天气作业的情形"]⟩
theorem rule_f6cb13ad1e55_15 (e : Evidence) :
    confirmed check_f6cb13ad1e55_15 e = true ↔ e.sameCase = true ∧ e.common check_f6cb13ad1e55_15.head = .yes ∧
      (∃ s ∈ check_f6cb13ad1e55_15.items, matched check_f6cb13ad1e55_15 e s = true) ∧
      (requiresAll check_f6cb13ad1e55_15.mode = true → ∀ s ∈ check_f6cb13ad1e55_15.items, accounted check_f6cb13ad1e55_15 e s = true) :=
  confirmed_iff check_f6cb13ad1e55_15 e
set_option maxRecDepth 4096 in
example : tests check_f6cb13ad1e55_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第六条（节选）　下列事项不作为代表议案提出：（一）中央和本市区级国家机关职权范围的事项；（二）市级行政机关、监察机关、司法机关职权范围的事项；（三）政党、社会团体、企业事业组织和个人的事项；（四）不属于市人民代表大会及其常务委员会职权范围的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_8b7fb74b7800_6 : Rule :=
  ⟨"下列事项不作为代表议案提出：", .candidate, ["中央和本市区级国家机关职权范围的事项", "市级行政机关、监察机关、司法机关职权范围的事项", "政党、社会团体、企业事业组织和个人的事项", "不属于市人民代表大会及其常务委员会职权范围的其他事项"]⟩
theorem rule_8b7fb74b7800_6 (e : Evidence) :
    confirmed check_8b7fb74b7800_6 e = true ↔ e.sameCase = true ∧ e.common check_8b7fb74b7800_6.head = .yes ∧
      (∃ s ∈ check_8b7fb74b7800_6.items, matched check_8b7fb74b7800_6 e s = true) ∧
      (requiresAll check_8b7fb74b7800_6.mode = true → ∀ s ∈ check_8b7fb74b7800_6.items, accounted check_8b7fb74b7800_6 e s = true) :=
  confirmed_iff check_8b7fb74b7800_6 e
set_option maxRecDepth 4096 in
example : tests check_8b7fb74b7800_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第三十六条（节选）　制定机关未按照书面审查意见或者处理计划修改或者废止规范性文件的，法制工作委员会、相关专委会、工作机构依法提出下列议案、建议，由人大常委会主任会议决定提请常委会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销；（四）要求本级人民政府对其工作部门制定的有关规范性文件予以撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_0c36f6d1d318_36 : Rule :=
  ⟨"制定机关未按照书面审查意见或者处理计划修改或者废止规范性文件的，法制工作委员会、相关专委会、工作机构依法提出下列议案、建议，由人大常委会主任会议决定提请常委会会议审议：", .candidate, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销", "要求本级人民政府对其工作部门制定的有关规范性文件予以撤销"]⟩
theorem rule_0c36f6d1d318_36 (e : Evidence) :
    confirmed check_0c36f6d1d318_36 e = true ↔ e.sameCase = true ∧ e.common check_0c36f6d1d318_36.head = .yes ∧
      (∃ s ∈ check_0c36f6d1d318_36.items, matched check_0c36f6d1d318_36 e s = true) ∧
      (requiresAll check_0c36f6d1d318_36.mode = true → ∀ s ∈ check_0c36f6d1d318_36.items, accounted check_0c36f6d1d318_36 e s = true) :=
  confirmed_iff check_0c36f6d1d318_36 e
set_option maxRecDepth 4096 in
example : tests check_0c36f6d1d318_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第十九条（节选）　企业工会承担职工参与企业民主管理的下列组织工作：（一）组织职工培训、学习有关法律知识和企业民主管理知识，增强职工参与企业民主管理意识，提高职工民主管理素质和议事能力；（二）组织选举或者推举职工代表、职工董事和职工监事；（三）负责职工大会、职工代表大会或者职工民主管理会议的筹备工作；（四）组织职工督促检查职工大会、职工代表大会或者职工民主管理会议决议的贯彻落实；（五）组织职工对职工代表、职工董事、职工监事进行评议和监督；（六）承担职工大会、职工代表大会交办的其他有关企业民主管理工作。
连续编号分项核对·列举事项的分项归属
-/
def check_4b0d181c5d4e_19 : Rule :=
  ⟨"企业工会承担职工参与企业民主管理的下列组织工作：", .candidate, ["组织职工培训、学习有关法律知识和企业民主管理知识，增强职工参与企业民主管理意识，提高职工民主管理素质和议事能力", "组织选举或者推举职工代表、职工董事和职工监事", "负责职工大会、职工代表大会或者职工民主管理会议的筹备工作", "组织职工督促检查职工大会、职工代表大会或者职工民主管理会议决议的贯彻落实", "组织职工对职工代表、职工董事、职工监事进行评议和监督", "承担职工大会、职工代表大会交办的其他有关企业民主管理工作"]⟩
theorem rule_4b0d181c5d4e_19 (e : Evidence) :
    confirmed check_4b0d181c5d4e_19 e = true ↔ e.sameCase = true ∧ e.common check_4b0d181c5d4e_19.head = .yes ∧
      (∃ s ∈ check_4b0d181c5d4e_19.items, matched check_4b0d181c5d4e_19 e s = true) ∧
      (requiresAll check_4b0d181c5d4e_19.mode = true → ∀ s ∈ check_4b0d181c5d4e_19.items, accounted check_4b0d181c5d4e_19 e s = true) :=
  confirmed_iff check_4b0d181c5d4e_19 e
set_option maxRecDepth 4096 in
example : tests check_4b0d181c5d4e_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第四十二条（节选）　非法用电的电量按照下列方法计算：（一）在供电设施上擅自接线用电的，按照所接设备额定容量乘以实际使用时间；（二）以其他方式非法用电的，按照计量电能表的最大额定电流值所指的容量或者变压器额定容量乘以实际使用时间。
连续编号分项核对·列举事项的分项归属
-/
def check_1932c9dd51bc_42 : Rule :=
  ⟨"非法用电的电量按照下列方法计算：", .candidate, ["在供电设施上擅自接线用电的，按照所接设备额定容量乘以实际使用时间", "以其他方式非法用电的，按照计量电能表的最大额定电流值所指的容量或者变压器额定容量乘以实际使用时间"]⟩
theorem rule_1932c9dd51bc_42 (e : Evidence) :
    confirmed check_1932c9dd51bc_42 e = true ↔ e.sameCase = true ∧ e.common check_1932c9dd51bc_42.head = .yes ∧
      (∃ s ∈ check_1932c9dd51bc_42.items, matched check_1932c9dd51bc_42 e s = true) ∧
      (requiresAll check_1932c9dd51bc_42.mode = true → ∀ s ∈ check_1932c9dd51bc_42.items, accounted check_1932c9dd51bc_42 e s = true) :=
  confirmed_iff check_1932c9dd51bc_42 e
set_option maxRecDepth 4096 in
example : tests check_1932c9dd51bc_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第十二条（节选）　新闻出版主管部门应当会同教育、文化和旅游、交通运输、民政等有关部门，根据需要在下列场所、机构和单位设置公共阅报栏（屏）、数字阅读设备等全民阅读设施，免费提供阅读服务：（一）住宅小区；（二）机场、车站、码头、公园、广场等公共场所；（三）博物馆、美术馆、文化馆、科技馆、档案馆、展览馆、纪念馆、陈列馆、青少年宫、工人文化宫等公共文化服务机构；（四）养老机构、教育机构。
连续编号分项核对·列举事项的分项归属
-/
def check_9bfd96fc31c7_12 : Rule :=
  ⟨"新闻出版主管部门应当会同教育、文化和旅游、交通运输、民政等有关部门，根据需要在下列场所、机构和单位设置公共阅报栏（屏）、数字阅读设备等全民阅读设施，免费提供阅读服务：", .candidate, ["住宅小区", "机场、车站、码头、公园、广场等公共场所", "博物馆、美术馆、文化馆、科技馆、档案馆、展览馆、纪念馆、陈列馆、青少年宫、工人文化宫等公共文化服务机构", "养老机构、教育机构"]⟩
theorem rule_9bfd96fc31c7_12 (e : Evidence) :
    confirmed check_9bfd96fc31c7_12 e = true ↔ e.sameCase = true ∧ e.common check_9bfd96fc31c7_12.head = .yes ∧
      (∃ s ∈ check_9bfd96fc31c7_12.items, matched check_9bfd96fc31c7_12 e s = true) ∧
      (requiresAll check_9bfd96fc31c7_12.mode = true → ∀ s ∈ check_9bfd96fc31c7_12.items, accounted check_9bfd96fc31c7_12 e s = true) :=
  confirmed_iff check_9bfd96fc31c7_12 e
set_option maxRecDepth 4096 in
example : tests check_9bfd96fc31c7_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第八条（节选）　农民专业合作社应当按照章程规定，为其成员提供以下基本服务：（一）组织采购种子、肥料、农药等农业生产资料；（二）按生产技术规程和产品质量标准组织生产；（三）组织开展生产技术培训和提供市场信息；（四）组织产品运输、贮藏和销售。
连续编号分项核对·列举事项的分项归属
-/
def check_d0155772349b_8 : Rule :=
  ⟨"农民专业合作社应当按照章程规定，为其成员提供以下基本服务：", .candidate, ["组织采购种子、肥料、农药等农业生产资料", "按生产技术规程和产品质量标准组织生产", "组织开展生产技术培训和提供市场信息", "组织产品运输、贮藏和销售"]⟩
theorem rule_d0155772349b_8 (e : Evidence) :
    confirmed check_d0155772349b_8 e = true ↔ e.sameCase = true ∧ e.common check_d0155772349b_8.head = .yes ∧
      (∃ s ∈ check_d0155772349b_8.items, matched check_d0155772349b_8 e s = true) ∧
      (requiresAll check_d0155772349b_8.mode = true → ∀ s ∈ check_d0155772349b_8.items, accounted check_d0155772349b_8 e s = true) :=
  confirmed_iff check_d0155772349b_8 e
set_option maxRecDepth 4096 in
example : tests check_d0155772349b_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第十二条（节选）　劳动保障行政部门对用人单位、就业服务机构和医疗服务机构的下列情况实施监察：（一）招用劳动者的方式、内容和条件；（二）与劳动者订立和履行劳动合同、集体合同；（三）支付劳动者工资和福利待遇；（四）执行工作时间和休息、休假制度；（五）社会保险登记和缴费；（六）女职工、未成年工特殊劳动保护；（七）用人单位开展职业培训；（八）制定劳动管理制度，并按照规定备案；（九）就业服务机构的中介服务、职业技能鉴定、职业培训；（十）医疗服务机构进行劳动能力鉴定和执行基本医疗保险规定；（十一）执行劳动保障法律、法规规定的其他情况。
连续编号分项核对·列举事项的分项归属
-/
def check_fdd56c4e47df_12 : Rule :=
  ⟨"劳动保障行政部门对用人单位、就业服务机构和医疗服务机构的下列情况实施监察：", .candidate, ["招用劳动者的方式、内容和条件", "与劳动者订立和履行劳动合同、集体合同", "支付劳动者工资和福利待遇", "执行工作时间和休息、休假制度", "社会保险登记和缴费", "女职工、未成年工特殊劳动保护", "用人单位开展职业培训", "制定劳动管理制度，并按照规定备案", "就业服务机构的中介服务、职业技能鉴定、职业培训", "医疗服务机构进行劳动能力鉴定和执行基本医疗保险规定", "执行劳动保障法律、法规规定的其他情况"]⟩
theorem rule_fdd56c4e47df_12 (e : Evidence) :
    confirmed check_fdd56c4e47df_12 e = true ↔ e.sameCase = true ∧ e.common check_fdd56c4e47df_12.head = .yes ∧
      (∃ s ∈ check_fdd56c4e47df_12.items, matched check_fdd56c4e47df_12 e s = true) ∧
      (requiresAll check_fdd56c4e47df_12.mode = true → ∀ s ∈ check_fdd56c4e47df_12.items, accounted check_fdd56c4e47df_12 e s = true) :=
  confirmed_iff check_fdd56c4e47df_12 e
set_option maxRecDepth 4096 in
example : tests check_fdd56c4e47df_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第十七条（节选）　公安机关接到医疗纠纷的治安警情后，应当按照下列规定处置：(一)立即组织警力赶赴现场；(二)开展教育疏导，制止过激行为，维护医疗秩序；(三)依法有效处置现场发生的各类违反治安管理的行为；(四)对患者在医疗机构内死亡，其家属拒绝将尸体移放殡仪馆或者太平间，经劝说无效的，公安机关有权责令其家属将尸体移送殡仪馆或者太平间，并按照有关法律、法规处理。
连续编号分项核对·列举事项的分项归属
-/
def check_d66391822e46_17 : Rule :=
  ⟨"公安机关接到医疗纠纷的治安警情后，应当按照下列规定处置：", .candidate, ["立即组织警力赶赴现场", "开展教育疏导，制止过激行为，维护医疗秩序", "依法有效处置现场发生的各类违反治安管理的行为", "对患者在医疗机构内死亡，其家属拒绝将尸体移放殡仪馆或者太平间，经劝说无效的，公安机关有权责令其家属将尸体移送殡仪馆或者太平间，并按照有关法律、法规处理"]⟩
theorem rule_d66391822e46_17 (e : Evidence) :
    confirmed check_d66391822e46_17 e = true ↔ e.sameCase = true ∧ e.common check_d66391822e46_17.head = .yes ∧
      (∃ s ∈ check_d66391822e46_17.items, matched check_d66391822e46_17 e s = true) ∧
      (requiresAll check_d66391822e46_17.mode = true → ∀ s ∈ check_d66391822e46_17.items, accounted check_d66391822e46_17 e s = true) :=
  confirmed_iff check_d66391822e46_17 e
set_option maxRecDepth 4096 in
example : tests check_d66391822e46_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第三条（节选）　本市按照国家有关规定对从事下列司法鉴定业务的鉴定人和鉴定机构实行统一登记管理：（一）法医类鉴定；（二）物证类鉴定；（三）声像资料鉴定；（四）环境损害鉴定；（五）国家规定的其他鉴定事项。
连续编号分项核对·列举事项的分项归属
-/
def check_ee98dc9bc782_3 : Rule :=
  ⟨"本市按照国家有关规定对从事下列司法鉴定业务的鉴定人和鉴定机构实行统一登记管理：", .candidate, ["法医类鉴定", "物证类鉴定", "声像资料鉴定", "环境损害鉴定", "国家规定的其他鉴定事项"]⟩
theorem rule_ee98dc9bc782_3 (e : Evidence) :
    confirmed check_ee98dc9bc782_3 e = true ↔ e.sameCase = true ∧ e.common check_ee98dc9bc782_3.head = .yes ∧
      (∃ s ∈ check_ee98dc9bc782_3.items, matched check_ee98dc9bc782_3 e s = true) ∧
      (requiresAll check_ee98dc9bc782_3.mode = true → ∀ s ∈ check_ee98dc9bc782_3.items, accounted check_ee98dc9bc782_3 e s = true) :=
  confirmed_iff check_ee98dc9bc782_3 e
set_option maxRecDepth 4096 in
example : tests check_ee98dc9bc782_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第十六条（节选）　以下地名的命名，由有关专业主管部门按照国家和本市有关规定报请批准或者依法确定，向市地名主管部门备案：（一）山、河流、湖泊、洼淀、滩涂、岛屿等自然地理实体名称；（二）公路、名胜古迹、纪念地、游览地等名称；（三）具有地名意义的机场、火车站、港口、码头等名称。
连续编号分项核对·列举事项的分项归属
-/
def check_1deeda4d6617_16 : Rule :=
  ⟨"以下地名的命名，由有关专业主管部门按照国家和本市有关规定报请批准或者依法确定，向市地名主管部门备案：", .candidate, ["山、河流、湖泊、洼淀、滩涂、岛屿等自然地理实体名称", "公路、名胜古迹、纪念地、游览地等名称", "具有地名意义的机场、火车站、港口、码头等名称"]⟩
theorem rule_1deeda4d6617_16 (e : Evidence) :
    confirmed check_1deeda4d6617_16 e = true ↔ e.sameCase = true ∧ e.common check_1deeda4d6617_16.head = .yes ∧
      (∃ s ∈ check_1deeda4d6617_16.items, matched check_1deeda4d6617_16 e s = true) ∧
      (requiresAll check_1deeda4d6617_16.mode = true → ∀ s ∈ check_1deeda4d6617_16.items, accounted check_1deeda4d6617_16 e s = true) :=
  confirmed_iff check_1deeda4d6617_16 e
set_option maxRecDepth 4096 in
example : tests check_1deeda4d6617_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第二十二条（节选）　下列情形，应当使用标准地名：（一）机关、团体、企业、事业单位的公告、文件、文书、证件；（二）报刊、广播、电视及网络媒体的新闻报道；（三）地图和地理教科书、地名典录等出版物；（四）公共场所、公共设施的地名标志；（五）房地产销售广告；（六）法律、法规、规章规定应当使用标准地名的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_1deeda4d6617_22 : Rule :=
  ⟨"下列情形，应当使用标准地名：", .candidate, ["机关、团体、企业、事业单位的公告、文件、文书、证件", "报刊、广播、电视及网络媒体的新闻报道", "地图和地理教科书、地名典录等出版物", "公共场所、公共设施的地名标志", "房地产销售广告", "法律、法规、规章规定应当使用标准地名的其他情形"]⟩
theorem rule_1deeda4d6617_22 (e : Evidence) :
    confirmed check_1deeda4d6617_22 e = true ↔ e.sameCase = true ∧ e.common check_1deeda4d6617_22.head = .yes ∧
      (∃ s ∈ check_1deeda4d6617_22.items, matched check_1deeda4d6617_22 e s = true) ∧
      (requiresAll check_1deeda4d6617_22.mode = true → ∀ s ∈ check_1deeda4d6617_22.items, accounted check_1deeda4d6617_22 e s = true) :=
  confirmed_iff check_1deeda4d6617_22 e
set_option maxRecDepth 4096 in
example : tests check_1deeda4d6617_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第二十五条（节选）　地名标志分别由下列部门或者单位设置：（一）村庄、集镇内的地名标志，由乡、镇人民政府设置；（二）河流、湖泊、水库、名胜古迹、纪念地、游览地等地名标志，由有关专业主管部门设置；（三）公路、道路、桥梁、机场、火车站、轨道交通站点、隧道、港口、码头、公园、广场等地名标志，由建设单位、养护管理单位或者有关专业主管部门设置；（四）门楼牌号地名标志，新建、改建、扩建建筑由建设单位设置，既有建筑由公安机关设置；（五）其他地名标志由市或者区地名主管部门设置。
连续编号分项核对·列举事项的分项归属
-/
def check_1deeda4d6617_25 : Rule :=
  ⟨"地名标志分别由下列部门或者单位设置：", .candidate, ["村庄、集镇内的地名标志，由乡、镇人民政府设置", "河流、湖泊、水库、名胜古迹、纪念地、游览地等地名标志，由有关专业主管部门设置", "公路、道路、桥梁、机场、火车站、轨道交通站点、隧道、港口、码头、公园、广场等地名标志，由建设单位、养护管理单位或者有关专业主管部门设置", "门楼牌号地名标志，新建、改建、扩建建筑由建设单位设置，既有建筑由公安机关设置", "其他地名标志由市或者区地名主管部门设置"]⟩
theorem rule_1deeda4d6617_25 (e : Evidence) :
    confirmed check_1deeda4d6617_25 e = true ↔ e.sameCase = true ∧ e.common check_1deeda4d6617_25.head = .yes ∧
      (∃ s ∈ check_1deeda4d6617_25.items, matched check_1deeda4d6617_25 e s = true) ∧
      (requiresAll check_1deeda4d6617_25.mode = true → ∀ s ∈ check_1deeda4d6617_25.items, accounted check_1deeda4d6617_25 e s = true) :=
  confirmed_iff check_1deeda4d6617_25 e
set_option maxRecDepth 4096 in
example : tests check_1deeda4d6617_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第二条（节选）　本条例适用于本市行政区域内的下列用人单位及其职工：（一）国有企业及其职工；（二）城镇集体所有制企业及其职工；（三）城镇中的乡镇企业及其城镇职工；（四）股份制企业和联营企业及其职工；（五）城镇中的私营企业和个体工商户及其职工；（六）外商投资企业和港、澳、台商投资企业及其中方职工；（七）外国企业和港、澳、台企业的驻津办事机构及其中方职工；（八）按照法律、法规的规定实行养老保险制度的其他用人单位及其职工。
连续编号分项核对·列举事项的分项归属
-/
def check_8f06f2d45a09_2 : Rule :=
  ⟨"本条例适用于本市行政区域内的下列用人单位及其职工：", .candidate, ["国有企业及其职工", "城镇集体所有制企业及其职工", "城镇中的乡镇企业及其城镇职工", "股份制企业和联营企业及其职工", "城镇中的私营企业和个体工商户及其职工", "外商投资企业和港、澳、台商投资企业及其中方职工", "外国企业和港、澳、台企业的驻津办事机构及其中方职工", "按照法律、法规的规定实行养老保险制度的其他用人单位及其职工"]⟩
theorem rule_8f06f2d45a09_2 (e : Evidence) :
    confirmed check_8f06f2d45a09_2 e = true ↔ e.sameCase = true ∧ e.common check_8f06f2d45a09_2.head = .yes ∧
      (∃ s ∈ check_8f06f2d45a09_2.items, matched check_8f06f2d45a09_2 e s = true) ∧
      (requiresAll check_8f06f2d45a09_2.mode = true → ∀ s ∈ check_8f06f2d45a09_2.items, accounted check_8f06f2d45a09_2 e s = true) :=
  confirmed_iff check_8f06f2d45a09_2 e
set_option maxRecDepth 4096 in
example : tests check_8f06f2d45a09_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第四十四条（节选）　医疗保障行政部门或者其他有关行政部门可以采取下列措施，依法对基本医疗保险基金使用情况开展监督检查：（一）进入被监督检查单位的有关场所进行调查、检查；（二）运用大数据、云计算等现代信息技术开展实时监测；（三）通过查阅、记录、复制等形式收集相关的证据材料，对可能被转移、隐匿或者灭失的资料予以封存；（四）询问与调查事项有关的单位和个人，要求其对与调查事项有关的问题作出说明、提供有关材料；（五）对隐匿、转移、侵占、挪用基本医疗保险基金的行为予以制止并责令改正；（六）依法可以采取的其他调查、检查措施。
连续编号分项核对·列举事项的分项归属
-/
def check_83ad3ddb4c04_44 : Rule :=
  ⟨"医疗保障行政部门或者其他有关行政部门可以采取下列措施，依法对基本医疗保险基金使用情况开展监督检查：", .candidate, ["进入被监督检查单位的有关场所进行调查、检查", "运用大数据、云计算等现代信息技术开展实时监测", "通过查阅、记录、复制等形式收集相关的证据材料，对可能被转移、隐匿或者灭失的资料予以封存", "询问与调查事项有关的单位和个人，要求其对与调查事项有关的问题作出说明、提供有关材料", "对隐匿、转移、侵占、挪用基本医疗保险基金的行为予以制止并责令改正", "依法可以采取的其他调查、检查措施"]⟩
theorem rule_83ad3ddb4c04_44 (e : Evidence) :
    confirmed check_83ad3ddb4c04_44 e = true ↔ e.sameCase = true ∧ e.common check_83ad3ddb4c04_44.head = .yes ∧
      (∃ s ∈ check_83ad3ddb4c04_44.items, matched check_83ad3ddb4c04_44 e s = true) ∧
      (requiresAll check_83ad3ddb4c04_44.mode = true → ∀ s ∈ check_83ad3ddb4c04_44.items, accounted check_83ad3ddb4c04_44 e s = true) :=
  confirmed_iff check_83ad3ddb4c04_44 e
set_option maxRecDepth 4096 in
example : tests check_83ad3ddb4c04_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第十二条（节选）　失业保险基金按规定用于下列支出：(一)失业保险金；(二)在领取失业保险金期间应当缴纳的基本医疗保险费和生育保险费；(三)在领取失业保险金期间死亡的失业人员的丧葬补助金及其供养的配偶、直系亲属的抚恤金；(四)在领取失业保险金期间接受职业培训、职业介绍的补贴；(五)对工作时间、岗位、收入不固定的灵活就业人员的社会保险补贴；(六)对失业人员进行公共培训实训的设施设备费用补贴；(七)参保单位和职工的社会保险、培训和岗位补贴等预防失业的补贴；(八)国家规定与失业保险有关的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_e62550966361_12 : Rule :=
  ⟨"失业保险基金按规定用于下列支出：", .candidate, ["失业保险金", "在领取失业保险金期间应当缴纳的基本医疗保险费和生育保险费", "在领取失业保险金期间死亡的失业人员的丧葬补助金及其供养的配偶、直系亲属的抚恤金", "在领取失业保险金期间接受职业培训、职业介绍的补贴", "对工作时间、岗位、收入不固定的灵活就业人员的社会保险补贴", "对失业人员进行公共培训实训的设施设备费用补贴", "参保单位和职工的社会保险、培训和岗位补贴等预防失业的补贴", "国家规定与失业保险有关的其他费用"]⟩
theorem rule_e62550966361_12 (e : Evidence) :
    confirmed check_e62550966361_12 e = true ↔ e.sameCase = true ∧ e.common check_e62550966361_12.head = .yes ∧
      (∃ s ∈ check_e62550966361_12.items, matched check_e62550966361_12 e s = true) ∧
      (requiresAll check_e62550966361_12.mode = true → ∀ s ∈ check_e62550966361_12.items, accounted check_e62550966361_12 e s = true) :=
  confirmed_iff check_e62550966361_12 e
set_option maxRecDepth 4096 in
example : tests check_e62550966361_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第十三条（节选）　失业人员具备下列条件的，可以领取失业保险金：(一)失业前所在单位和本人按照规定参加失业保险，且累计缴纳失业保险费满一年；(二)非因本人意愿中断就业；(三)已办理失业登记，并有求职要求。
连续编号分项核对·列举事项的分项归属
-/
def check_e62550966361_13 : Rule :=
  ⟨"失业人员具备下列条件的，可以领取失业保险金：", .candidate, ["失业前所在单位和本人按照规定参加失业保险，且累计缴纳失业保险费满一年", "非因本人意愿中断就业", "已办理失业登记，并有求职要求"]⟩
theorem rule_e62550966361_13 (e : Evidence) :
    confirmed check_e62550966361_13 e = true ↔ e.sameCase = true ∧ e.common check_e62550966361_13.head = .yes ∧
      (∃ s ∈ check_e62550966361_13.items, matched check_e62550966361_13 e s = true) ∧
      (requiresAll check_e62550966361_13.mode = true → ∀ s ∈ check_e62550966361_13.items, accounted check_e62550966361_13 e s = true) :=
  confirmed_iff check_e62550966361_13 e
set_option maxRecDepth 4096 in
example : tests check_e62550966361_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第九条（节选）　经营者不得采取下列手段，对商品质量、产地等作引人误解的虚假表示：（一）伪造或者冒用认证标志、名优标志等质量标志，使用无效的质量标志；（二）伪造、冒用或者擅自使用清真和其他特有的商品标志；（三）伪造或者冒用质量检验合格证明、许可证号、准产证号或者监制单位；（四）伪造或者冒用中文标明的产品名称、生产厂名和厂址以及商品的加工地、制造地、生产地；（五）伪造商品的规格、性能、等级、用途、制作成份及其含量；（六）伪造商品生产日期、安全使用期和失效日期，或者对日期作模糊的标注。
连续编号分项核对·列举禁令的行为命中
-/
def check_c0eb69eaf61a_9 : Rule :=
  ⟨"经营者不得采取下列手段，对商品质量、产地等作引人误解的虚假表示：", .prohibited, ["伪造或者冒用认证标志、名优标志等质量标志，使用无效的质量标志", "伪造、冒用或者擅自使用清真和其他特有的商品标志", "伪造或者冒用质量检验合格证明、许可证号、准产证号或者监制单位", "伪造或者冒用中文标明的产品名称、生产厂名和厂址以及商品的加工地、制造地、生产地", "伪造商品的规格、性能、等级、用途、制作成份及其含量", "伪造商品生产日期、安全使用期和失效日期，或者对日期作模糊的标注"]⟩
theorem rule_c0eb69eaf61a_9 (e : Evidence) :
    confirmed check_c0eb69eaf61a_9 e = true ↔ e.sameCase = true ∧ e.common check_c0eb69eaf61a_9.head = .yes ∧
      (∃ s ∈ check_c0eb69eaf61a_9.items, matched check_c0eb69eaf61a_9 e s = true) ∧
      (requiresAll check_c0eb69eaf61a_9.mode = true → ∀ s ∈ check_c0eb69eaf61a_9.items, accounted check_c0eb69eaf61a_9 e s = true) :=
  confirmed_iff check_c0eb69eaf61a_9 e
set_option maxRecDepth 4096 in
example : tests check_c0eb69eaf61a_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第十一条（节选）　公用企业或者其他依法具有独占地位的经营者，不得有下列限制公平竞争的行为：（一）限定他人购买和使用其指定的经营者提供的商品，而不允许购买和使用其他经营者提供的符合技术标准要求的同类商品；（二）强制他人购买和使用其提供的或者其指定经营者提供的不必要的商品和配件；（三）以检验商品质量、性能等为借口，阻碍购买和使用其他经营者提供的符合技术标准要求的商品；（四）对不接受其不合理条件的，拒绝、中断、拖延、削减供应相关商品或者滥收费用。
连续编号分项核对·列举禁令的行为命中
-/
def check_c0eb69eaf61a_11 : Rule :=
  ⟨"公用企业或者其他依法具有独占地位的经营者，不得有下列限制公平竞争的行为：", .prohibited, ["限定他人购买和使用其指定的经营者提供的商品，而不允许购买和使用其他经营者提供的符合技术标准要求的同类商品", "强制他人购买和使用其提供的或者其指定经营者提供的不必要的商品和配件", "以检验商品质量、性能等为借口，阻碍购买和使用其他经营者提供的符合技术标准要求的商品", "对不接受其不合理条件的，拒绝、中断、拖延、削减供应相关商品或者滥收费用"]⟩
theorem rule_c0eb69eaf61a_11 (e : Evidence) :
    confirmed check_c0eb69eaf61a_11 e = true ↔ e.sameCase = true ∧ e.common check_c0eb69eaf61a_11.head = .yes ∧
      (∃ s ∈ check_c0eb69eaf61a_11.items, matched check_c0eb69eaf61a_11 e s = true) ∧
      (requiresAll check_c0eb69eaf61a_11.mode = true → ∀ s ∈ check_c0eb69eaf61a_11.items, accounted check_c0eb69eaf61a_11 e s = true) :=
  confirmed_iff check_c0eb69eaf61a_11 e
set_option maxRecDepth 4096 in
example : tests check_c0eb69eaf61a_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第二十三条（节选）　市和区妇女儿童保健和计划生育技术服务机构及街、乡、镇社区卫生服务中心（卫生院）根据职责分工，提供下列婴幼儿保健服务：（一）建立儿童保健手册，对新生儿进行定期访视；（二）对婴幼儿进行定期健康检查和预防接种；（三）提供有关母乳喂养、合理膳食、生长发育、心理健康等指导和咨询；（四）开展婴幼儿疾病筛查，并采取干预措施；（五）卫生计生行政部门规定的其他婴幼儿保健服务。
连续编号分项核对·列举事项的分项归属
-/
def check_2f6c88a4c174_23 : Rule :=
  ⟨"市和区妇女儿童保健和计划生育技术服务机构及街、乡、镇社区卫生服务中心（卫生院）根据职责分工，提供下列婴幼儿保健服务：", .candidate, ["建立儿童保健手册，对新生儿进行定期访视", "对婴幼儿进行定期健康检查和预防接种", "提供有关母乳喂养、合理膳食、生长发育、心理健康等指导和咨询", "开展婴幼儿疾病筛查，并采取干预措施", "卫生计生行政部门规定的其他婴幼儿保健服务"]⟩
theorem rule_2f6c88a4c174_23 (e : Evidence) :
    confirmed check_2f6c88a4c174_23 e = true ↔ e.sameCase = true ∧ e.common check_2f6c88a4c174_23.head = .yes ∧
      (∃ s ∈ check_2f6c88a4c174_23.items, matched check_2f6c88a4c174_23 e s = true) ∧
      (requiresAll check_2f6c88a4c174_23.mode = true → ∀ s ∈ check_2f6c88a4c174_23.items, accounted check_2f6c88a4c174_23 e s = true) :=
  confirmed_iff check_2f6c88a4c174_23 e
set_option maxRecDepth 4096 in
example : tests check_2f6c88a4c174_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第五条（节选）　审计机关按照法定职权和程序，对下列事项的真实性、合法性、效益性进行审计监督：（一）本级财政预算执行情况和其他财政收支情况；（二）本级各部门、本级政府派出机构和下级人民政府预算执行情况、决算和其他财政收支情况；（三）使用财政资金的事业组织和具有管理公共事务职能事业组织的财务收支；（四）本市所属的国有金融机构、国有资本占控股或者主导地位的金融机构的资产、负债、损益；（五）本市所属的国有企业、国有资本占控股或者主导地位的企业的资产、负债、损益；（六）市和区、县政府投资或者以政府投资为主的建设项目的预算执行情况和决算；（七）国际组织和外国政府援助项目、贷款项目的财务收支；（八）国家和本市规定由审计机关进行审计监督的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_6a4c89ac941f_5 : Rule :=
  ⟨"审计机关按照法定职权和程序，对下列事项的真实性、合法性、效益性进行审计监督：", .candidate, ["本级财政预算执行情况和其他财政收支情况", "本级各部门、本级政府派出机构和下级人民政府预算执行情况、决算和其他财政收支情况", "使用财政资金的事业组织和具有管理公共事务职能事业组织的财务收支", "本市所属的国有金融机构、国有资本占控股或者主导地位的金融机构的资产、负债、损益", "本市所属的国有企业、国有资本占控股或者主导地位的企业的资产、负债、损益", "市和区、县政府投资或者以政府投资为主的建设项目的预算执行情况和决算", "国际组织和外国政府援助项目、贷款项目的财务收支", "国家和本市规定由审计机关进行审计监督的其他事项"]⟩
theorem rule_6a4c89ac941f_5 (e : Evidence) :
    confirmed check_6a4c89ac941f_5 e = true ↔ e.sameCase = true ∧ e.common check_6a4c89ac941f_5.head = .yes ∧
      (∃ s ∈ check_6a4c89ac941f_5.items, matched check_6a4c89ac941f_5 e s = true) ∧
      (requiresAll check_6a4c89ac941f_5.mode = true → ∀ s ∈ check_6a4c89ac941f_5.items, accounted check_6a4c89ac941f_5 e s = true) :=
  confirmed_iff check_6a4c89ac941f_5 e
set_option maxRecDepth 4096 in
example : tests check_6a4c89ac941f_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第六条（节选）　审计机关依法对下列由政府管理或者由政府授权、委托有关单位管理的基金或者资金的筹集、管理和使用，进行审计监督：（一）社会保障基金，包括养老、医疗、工伤、失业、生育等社会保险基金，救济、救灾、扶贫等社会救助基金，社会福利基金，以及发展社会保障事业的其他专项基金；（二）社会捐赠资金，包括来源于境内外的货币、有价证券和实物等各种形式的捐赠；（三）依法设立的其他有关基金、资金。
连续编号分项核对·列举事项的分项归属
-/
def check_6a4c89ac941f_6 : Rule :=
  ⟨"审计机关依法对下列由政府管理或者由政府授权、委托有关单位管理的基金或者资金的筹集、管理和使用，进行审计监督：", .candidate, ["社会保障基金，包括养老、医疗、工伤、失业、生育等社会保险基金，救济、救灾、扶贫等社会救助基金，社会福利基金，以及发展社会保障事业的其他专项基金", "社会捐赠资金，包括来源于境内外的货币、有价证券和实物等各种形式的捐赠", "依法设立的其他有关基金、资金"]⟩
theorem rule_6a4c89ac941f_6 (e : Evidence) :
    confirmed check_6a4c89ac941f_6 e = true ↔ e.sameCase = true ∧ e.common check_6a4c89ac941f_6.head = .yes ∧
      (∃ s ∈ check_6a4c89ac941f_6.items, matched check_6a4c89ac941f_6 e s = true) ∧
      (requiresAll check_6a4c89ac941f_6.mode = true → ∀ s ∈ check_6a4c89ac941f_6.items, accounted check_6a4c89ac941f_6 e s = true) :=
  confirmed_iff check_6a4c89ac941f_6 e
set_option maxRecDepth 4096 in
example : tests check_6a4c89ac941f_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第十一条（节选）　规划主管部门在编制、修改控制性详细规划时，应当对下列客流集中的区域规划客运公共交通场站：(一)机场、铁路客运站、客运码头、长途汽车首末站、城市轨道交通枢纽站；(二)大型的商业中心、文化娱乐场所、旅游景区、体育场馆、医疗机构；(三)大型居住区、产业园区、教育园区；(四)其他客流集中的公共场所。
连续编号分项核对·列举事项的分项归属
-/
def check_1c2db3962bd1_11 : Rule :=
  ⟨"规划主管部门在编制、修改控制性详细规划时，应当对下列客流集中的区域规划客运公共交通场站：", .candidate, ["机场、铁路客运站、客运码头、长途汽车首末站、城市轨道交通枢纽站", "大型的商业中心、文化娱乐场所、旅游景区、体育场馆、医疗机构", "大型居住区、产业园区、教育园区", "其他客流集中的公共场所"]⟩
theorem rule_1c2db3962bd1_11 (e : Evidence) :
    confirmed check_1c2db3962bd1_11 e = true ↔ e.sameCase = true ∧ e.common check_1c2db3962bd1_11.head = .yes ∧
      (∃ s ∈ check_1c2db3962bd1_11.items, matched check_1c2db3962bd1_11 e s = true) ∧
      (requiresAll check_1c2db3962bd1_11.mode = true → ∀ s ∈ check_1c2db3962bd1_11.items, accounted check_1c2db3962bd1_11 e s = true) :=
  confirmed_iff check_1c2db3962bd1_11 e
set_option maxRecDepth 4096 in
example : tests check_1c2db3962bd1_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第十三条（节选）　工会劳动法律监督主要包括下列事项：（一）平等就业情况;（二）劳动合同的订立、履行、变更、解除和终止情况;（三）集体协商和集体合同的签订、履行情况;（四）工资支付、福利待遇、加班工资、最低工资规定落实情况；（五）工作时间、休息、休假制度的执行情况;（六）劳动安全、职业病防治等职业安全健康情况;（七）执行养老、医疗、工伤、失业、生育等社会保险规定情况；（八）女职工、未成年工等劳动特殊保护情况;（九）职工大会、职工代表大会等保障劳动者权益的民主管理制度的建立和执行情况;（十）职工教育培训及其经费提取、使用情况;（十一）保障劳务派遣人员合法权益的情况；（十二）直接涉及劳动者利益的用人单位内部管理制度的制定、修改和执行情况或者重大事项的决定和执行情况。
连续编号分项核对·列举事项的分项归属
-/
def check_6583d99f1c45_13 : Rule :=
  ⟨"工会劳动法律监督主要包括下列事项：", .candidate, ["平等就业情况", "劳动合同的订立、履行、变更、解除和终止情况", "集体协商和集体合同的签订、履行情况", "工资支付、福利待遇、加班工资、最低工资规定落实情况", "工作时间、休息、休假制度的执行情况", "劳动安全、职业病防治等职业安全健康情况", "执行养老、医疗、工伤、失业、生育等社会保险规定情况", "女职工、未成年工等劳动特殊保护情况", "职工大会、职工代表大会等保障劳动者权益的民主管理制度的建立和执行情况", "职工教育培训及其经费提取、使用情况", "保障劳务派遣人员合法权益的情况", "直接涉及劳动者利益的用人单位内部管理制度的制定、修改和执行情况或者重大事项的决定和执行情况"]⟩
theorem rule_6583d99f1c45_13 (e : Evidence) :
    confirmed check_6583d99f1c45_13 e = true ↔ e.sameCase = true ∧ e.common check_6583d99f1c45_13.head = .yes ∧
      (∃ s ∈ check_6583d99f1c45_13.items, matched check_6583d99f1c45_13 e s = true) ∧
      (requiresAll check_6583d99f1c45_13.mode = true → ∀ s ∈ check_6583d99f1c45_13.items, accounted check_6583d99f1c45_13 e s = true) :=
  confirmed_iff check_6583d99f1c45_13 e
set_option maxRecDepth 4096 in
example : tests check_6583d99f1c45_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第七条（节选）　下列单位从事建筑活动，应当依法取得相应等级的资质或者资格：（一）建设工程勘察、设计、施工、工程监理单位；（二）建设工程造价咨询、招标代理和质量检测单位；（三）建筑构配件、商品混凝土生产经营单位；（四）国家规定必须取得资质或者资格的其他单位。
连续编号分项核对·列举事项的分项归属
-/
def check_11269947277d_7 : Rule :=
  ⟨"下列单位从事建筑活动，应当依法取得相应等级的资质或者资格：", .candidate, ["建设工程勘察、设计、施工、工程监理单位", "建设工程造价咨询、招标代理和质量检测单位", "建筑构配件、商品混凝土生产经营单位", "国家规定必须取得资质或者资格的其他单位"]⟩
theorem rule_11269947277d_7 (e : Evidence) :
    confirmed check_11269947277d_7 e = true ↔ e.sameCase = true ∧ e.common check_11269947277d_7.head = .yes ∧
      (∃ s ∈ check_11269947277d_7.items, matched check_11269947277d_7 e s = true) ∧
      (requiresAll check_11269947277d_7.mode = true → ∀ s ∈ check_11269947277d_7.items, accounted check_11269947277d_7 e s = true) :=
  confirmed_iff check_11269947277d_7 e
set_option maxRecDepth 4096 in
example : tests check_11269947277d_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第六条（节选）　禁止在下列场所吸烟：（一）托幼机构、少年宫、中小学校及中等职业学校等场所的室内外区域，其他各级各类学校、培训机构的室内区域；（二）妇幼保健机构、儿童医院的室内外区域，其他各级各类医疗卫生机构的室内区域；（三）儿童福利院的室内外区域，其他社会福利机构的室内区域；（四）图书馆（室）、档案馆、博物馆、纪念馆、科技馆（宫）、美术馆、展览馆、影剧院、音乐厅、文化馆（宫）、青年宫及其他科教、文化、艺术场所的室内区域；（五）录像厅（室）、游艺厅（室）等娱乐场所和互联网上网服务营业场所的室内区域；（六）商场（店）、超市、书店等购物场所的室内营业区域；（七）公共体育场馆、运动健身场所的室内区域及室外的观众区、比赛区；（八）文物保护单位、公园等场所的室内区域；（九）宾馆、旅店等提供住宿服务场所的室内公共区域和无烟客房；（十）机关、团体的室内区域；（十一）本条前十项以外的单位和组织的办公室、会议室、餐厅，以及向公众提供金融、邮政、电信和其他公共服务的室内区域；（十二）客运公共汽车、长途汽车、电车、出租汽车、城市轨道交通车辆、船舶、飞机、火车等公共交通工具内，以及售票厅、等候室、室内站台等室内区域；（十三）法律、法规和规章确定的其他禁止吸烟的场所及区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_50f9571e3ab5_6 : Rule :=
  ⟨"禁止在下列场所吸烟：", .prohibited, ["托幼机构、少年宫、中小学校及中等职业学校等场所的室内外区域，其他各级各类学校、培训机构的室内区域", "妇幼保健机构、儿童医院的室内外区域，其他各级各类医疗卫生机构的室内区域", "儿童福利院的室内外区域，其他社会福利机构的室内区域", "图书馆（室）、档案馆、博物馆、纪念馆、科技馆（宫）、美术馆、展览馆、影剧院、音乐厅、文化馆（宫）、青年宫及其他科教、文化、艺术场所的室内区域", "录像厅（室）、游艺厅（室）等娱乐场所和互联网上网服务营业场所的室内区域", "商场（店）、超市、书店等购物场所的室内营业区域", "公共体育场馆、运动健身场所的室内区域及室外的观众区、比赛区", "文物保护单位、公园等场所的室内区域", "宾馆、旅店等提供住宿服务场所的室内公共区域和无烟客房", "机关、团体的室内区域", "本条前十项以外的单位和组织的办公室、会议室、餐厅，以及向公众提供金融、邮政、电信和其他公共服务的室内区域", "客运公共汽车、长途汽车、电车、出租汽车、城市轨道交通车辆、船舶、飞机、火车等公共交通工具内，以及售票厅、等候室、室内站台等室内区域", "法律、法规和规章确定的其他禁止吸烟的场所及区域"]⟩
theorem rule_50f9571e3ab5_6 (e : Evidence) :
    confirmed check_50f9571e3ab5_6 e = true ↔ e.sameCase = true ∧ e.common check_50f9571e3ab5_6.head = .yes ∧
      (∃ s ∈ check_50f9571e3ab5_6.items, matched check_50f9571e3ab5_6 e s = true) ∧
      (requiresAll check_50f9571e3ab5_6.mode = true → ∀ s ∈ check_50f9571e3ab5_6.items, accounted check_50f9571e3ab5_6 e s = true) :=
  confirmed_iff check_50f9571e3ab5_6 e
set_option maxRecDepth 4096 in
example : tests check_50f9571e3ab5_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第十六条（节选）　村民委员会选举前，应当对下列人员进行登记，列入参加选举的村民名单：（一）户籍在本村并且在本村居住的村民；（二）户籍在本村，不在本村居住，本人表示参加选举的村民；（三）户籍不在本村，在本村居住一年以上，本人申请参加选举，并且经村民会议或者村民代表会议同意参加选举的公民。
连续编号分项核对·列举事项的分项归属
-/
def check_86e101a0c174_16 : Rule :=
  ⟨"村民委员会选举前，应当对下列人员进行登记，列入参加选举的村民名单：", .candidate, ["户籍在本村并且在本村居住的村民", "户籍在本村，不在本村居住，本人表示参加选举的村民", "户籍不在本村，在本村居住一年以上，本人申请参加选举，并且经村民会议或者村民代表会议同意参加选举的公民"]⟩
theorem rule_86e101a0c174_16 (e : Evidence) :
    confirmed check_86e101a0c174_16 e = true ↔ e.sameCase = true ∧ e.common check_86e101a0c174_16.head = .yes ∧
      (∃ s ∈ check_86e101a0c174_16.items, matched check_86e101a0c174_16 e s = true) ∧
      (requiresAll check_86e101a0c174_16.mode = true → ∀ s ∈ check_86e101a0c174_16.items, accounted check_86e101a0c174_16 e s = true) :=
  confirmed_iff check_86e101a0c174_16 e
set_option maxRecDepth 4096 in
example : tests check_86e101a0c174_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第四十八条（节选）　档案主管部门应当对下列档案进行重点监督管理：（一）具有永久保存价值的档案；（二）重大项目、重大活动和突发事件应对等形成的档案；（三）发生机构变动或者撤销、合并等情形的机关、群团组织、国有企业事业单位的档案；（四）其他需要重点监管的档案。
连续编号分项核对·列举事项的分项归属
-/
def check_a01d2347a516_48 : Rule :=
  ⟨"档案主管部门应当对下列档案进行重点监督管理：", .candidate, ["具有永久保存价值的档案", "重大项目、重大活动和突发事件应对等形成的档案", "发生机构变动或者撤销、合并等情形的机关、群团组织、国有企业事业单位的档案", "其他需要重点监管的档案"]⟩
theorem rule_a01d2347a516_48 (e : Evidence) :
    confirmed check_a01d2347a516_48 e = true ↔ e.sameCase = true ∧ e.common check_a01d2347a516_48.head = .yes ∧
      (∃ s ∈ check_a01d2347a516_48.items, matched check_a01d2347a516_48 e s = true) ∧
      (requiresAll check_a01d2347a516_48.mode = true → ∀ s ∈ check_a01d2347a516_48.items, accounted check_a01d2347a516_48 e s = true) :=
  confirmed_iff check_a01d2347a516_48 e
set_option maxRecDepth 4096 in
example : tests check_a01d2347a516_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第十一条（节选）　办理遗体火化手续，应当按照下列规定出具证明：（一）正常死亡的遗体火化，凭市卫生行政部门规定的医疗机构出具的死亡证明；（二）非正常死亡的遗体、无主或者无名的遗体火化，凭县级以上公安或者卫生行政部门出具的证明。
连续编号分项核对·列举事项的分项归属
-/
def check_64835e543afa_11 : Rule :=
  ⟨"办理遗体火化手续，应当按照下列规定出具证明：", .candidate, ["正常死亡的遗体火化，凭市卫生行政部门规定的医疗机构出具的死亡证明", "非正常死亡的遗体、无主或者无名的遗体火化，凭县级以上公安或者卫生行政部门出具的证明"]⟩
theorem rule_64835e543afa_11 (e : Evidence) :
    confirmed check_64835e543afa_11 e = true ↔ e.sameCase = true ∧ e.common check_64835e543afa_11.head = .yes ∧
      (∃ s ∈ check_64835e543afa_11.items, matched check_64835e543afa_11 e s = true) ∧
      (requiresAll check_64835e543afa_11.mode = true → ∀ s ∈ check_64835e543afa_11.items, accounted check_64835e543afa_11 e s = true) :=
  confirmed_iff check_64835e543afa_11 e
set_option maxRecDepth 4096 in
example : tests check_64835e543afa_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第九十三条（节选）　企业事业单位和其他生产经营者违反本条例规定，有下列行为之一，尚不构成犯罪的，除按照有关法律、法规规定予以处罚外，由生态环境主管部门将案件移送公安机关，并由公安机关对其直接负责的主管人员和其他直接责任人员依照环境保护法的规定处以拘留：（一）建设项目未依法进行环境影响评价，被责令停止建设，拒不执行的；（二）未依法取得排污许可证排放水污染物，被责令停止排污，拒不执行的；（三）通过雨水管道、暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物的。
连续编号分项核对·择一事由的触发
-/
def check_6796228f520e_93 : Rule :=
  ⟨"企业事业单位和其他生产经营者违反本条例规定，有下列行为之一，尚不构成犯罪的，除按照有关法律、法规规定予以处罚外，由生态环境主管部门将案件移送公安机关，并由公安机关对其直接负责的主管人员和其他直接责任人员依照环境保护法的规定处以拘留：", .reason, ["建设项目未依法进行环境影响评价，被责令停止建设，拒不执行的", "未依法取得排污许可证排放水污染物，被责令停止排污，拒不执行的", "通过雨水管道、暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物的"]⟩
theorem rule_6796228f520e_93 (e : Evidence) :
    confirmed check_6796228f520e_93 e = true ↔ e.sameCase = true ∧ e.common check_6796228f520e_93.head = .yes ∧
      (∃ s ∈ check_6796228f520e_93.items, matched check_6796228f520e_93 e s = true) ∧
      (requiresAll check_6796228f520e_93.mode = true → ∀ s ∈ check_6796228f520e_93.items, accounted check_6796228f520e_93 e s = true) :=
  confirmed_iff check_6796228f520e_93 e
set_option maxRecDepth 4096 in
example : tests check_6796228f520e_93 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第九条（节选）　下列出海船舶所有人应当持船舶主管部门核发的船舶登记证书等材料，向公安边防部门申请办理出海船舶户口簿：(一)渔业船舶；(二)客运、货运等交通运输船舶；(三)游艇、游船等船舶；(四)供油船、供水船等供给船舶；(五)工程船舶；(六)国家规定应当办理出海船舶户口簿的其他船舶。
连续编号分项核对·列举事项的分项归属
-/
def check_93b9635b56c0_9 : Rule :=
  ⟨"下列出海船舶所有人应当持船舶主管部门核发的船舶登记证书等材料，向公安边防部门申请办理出海船舶户口簿：", .candidate, ["渔业船舶", "客运、货运等交通运输船舶", "游艇、游船等船舶", "供油船、供水船等供给船舶", "工程船舶", "国家规定应当办理出海船舶户口簿的其他船舶"]⟩
theorem rule_93b9635b56c0_9 (e : Evidence) :
    confirmed check_93b9635b56c0_9 e = true ↔ e.sameCase = true ∧ e.common check_93b9635b56c0_9.head = .yes ∧
      (∃ s ∈ check_93b9635b56c0_9.items, matched check_93b9635b56c0_9 e s = true) ∧
      (requiresAll check_93b9635b56c0_9.mode = true → ∀ s ∈ check_93b9635b56c0_9.items, accounted check_93b9635b56c0_9 e s = true) :=
  confirmed_iff check_93b9635b56c0_9 e
set_option maxRecDepth 4096 in
example : tests check_93b9635b56c0_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第十八条（节选）　下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿；（二）请求给予社会保险待遇或者社会救助；（三）请求发给抚恤金；（四）请求给付赡养费、抚养费、扶养费；（五）请求确认劳动关系或者支付劳动报酬；（六）请求认定公民无民事行为能力或者限制民事行为能力；（七）请求工伤事故、交通事故、食品药品安全事故、医疗事故、产品质量事故人身损害赔偿；（八）请求环境污染、生态破坏损害赔偿；（九）因使用直接用于农业生产的伪劣生产资料，导致农业生产经济损失请求损害赔偿；（十）法律、法规、规章规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_8a4910fa2c92_18 : Rule :=
  ⟨"下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：", .candidate, ["依法请求国家赔偿", "请求给予社会保险待遇或者社会救助", "请求发给抚恤金", "请求给付赡养费、抚养费、扶养费", "请求确认劳动关系或者支付劳动报酬", "请求认定公民无民事行为能力或者限制民事行为能力", "请求工伤事故、交通事故、食品药品安全事故、医疗事故、产品质量事故人身损害赔偿", "请求环境污染、生态破坏损害赔偿", "因使用直接用于农业生产的伪劣生产资料，导致农业生产经济损失请求损害赔偿", "法律、法规、规章规定的其他情形"]⟩
theorem rule_8a4910fa2c92_18 (e : Evidence) :
    confirmed check_8a4910fa2c92_18 e = true ↔ e.sameCase = true ∧ e.common check_8a4910fa2c92_18.head = .yes ∧
      (∃ s ∈ check_8a4910fa2c92_18.items, matched check_8a4910fa2c92_18 e s = true) ∧
      (requiresAll check_8a4910fa2c92_18.mode = true → ∀ s ∈ check_8a4910fa2c92_18.items, accounted check_8a4910fa2c92_18 e s = true) :=
  confirmed_iff check_8a4910fa2c92_18 e
set_option maxRecDepth 4096 in
example : tests check_8a4910fa2c92_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第三十二条（节选）　法律援助机构应当在司法行政部门指导下完善法律援助案件质量考核机制，督促法律援助人员改进服务方式、提高服务质量，可以采取下列方式对法律援助案件进行质量评价：（一）通过庭审旁听，评价法律援助人员辩护或者代理表现；（二）定期开展案卷检查工作；（三）通过听取办案人员意见等方式，征询司法机关意见；（四）对受援人进行回访，测评受援人满意度；（五）需要采取的其他质量评价方式。
连续编号分项核对·列举事项的分项归属
-/
def check_8a4910fa2c92_32 : Rule :=
  ⟨"法律援助机构应当在司法行政部门指导下完善法律援助案件质量考核机制，督促法律援助人员改进服务方式、提高服务质量，可以采取下列方式对法律援助案件进行质量评价：", .candidate, ["通过庭审旁听，评价法律援助人员辩护或者代理表现", "定期开展案卷检查工作", "通过听取办案人员意见等方式，征询司法机关意见", "对受援人进行回访，测评受援人满意度", "需要采取的其他质量评价方式"]⟩
theorem rule_8a4910fa2c92_32 (e : Evidence) :
    confirmed check_8a4910fa2c92_32 e = true ↔ e.sameCase = true ∧ e.common check_8a4910fa2c92_32.head = .yes ∧
      (∃ s ∈ check_8a4910fa2c92_32.items, matched check_8a4910fa2c92_32 e s = true) ∧
      (requiresAll check_8a4910fa2c92_32.mode = true → ∀ s ∈ check_8a4910fa2c92_32.items, accounted check_8a4910fa2c92_32 e s = true) :=
  confirmed_iff check_8a4910fa2c92_32 e
set_option maxRecDepth 4096 in
example : tests check_8a4910fa2c92_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第十四条（节选）　市规划资源部门负责组织实施下列基础测绘工作：（一）本市测绘基准体系的建立和维护，包含平面控制网、高程控制网、卫星导航定位基准服务系统及其设施等；（二）永久性测量标志的普查、管理及维护；（三）本市基础航空摄影和基础地理信息遥感资料的获取与处理；（四）本市1︰2000、1︰10000比例尺的地图、影像图和数字化产品的测制和更新；（五）本市基础地理信息系统、地理信息公共服务平台的建立、更新和维护；（六）本市实景三维建设与更新；（七）标准地图等公益性地图的编制、更新；（八）国家确定的其他基础测绘工作。
连续编号分项核对·列举事项的分项归属
-/
def check_fdd73ddfb5d6_14 : Rule :=
  ⟨"市规划资源部门负责组织实施下列基础测绘工作：", .candidate, ["本市测绘基准体系的建立和维护，包含平面控制网、高程控制网、卫星导航定位基准服务系统及其设施等", "永久性测量标志的普查、管理及维护", "本市基础航空摄影和基础地理信息遥感资料的获取与处理", "本市1︰2000、1︰10000比例尺的地图、影像图和数字化产品的测制和更新", "本市基础地理信息系统、地理信息公共服务平台的建立、更新和维护", "本市实景三维建设与更新", "标准地图等公益性地图的编制、更新", "国家确定的其他基础测绘工作"]⟩
theorem rule_fdd73ddfb5d6_14 (e : Evidence) :
    confirmed check_fdd73ddfb5d6_14 e = true ↔ e.sameCase = true ∧ e.common check_fdd73ddfb5d6_14.head = .yes ∧
      (∃ s ∈ check_fdd73ddfb5d6_14.items, matched check_fdd73ddfb5d6_14 e s = true) ∧
      (requiresAll check_fdd73ddfb5d6_14.mode = true → ∀ s ∈ check_fdd73ddfb5d6_14.items, accounted check_fdd73ddfb5d6_14 e s = true) :=
  confirmed_iff check_fdd73ddfb5d6_14 e
set_option maxRecDepth 4096 in
example : tests check_fdd73ddfb5d6_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第二十九条（节选）　禁止经营者采取下列手段欺诈消费者：（一）掺杂、掺假，以假充真、以次充好，以不合格产品冒充合格产品；（二）假冒注册商标，伪造质量认证标志，假冒产地，冒用知名商品特有名称、包装、装潢或者他人厂名、厂址；（三）以虚假的价格、广告、说明、标准、样品、现场演示、有奖销售等方式诱导消费者；（四）雇佣他人以虚假购买或者使用等欺骗手段进行消费诱导；（五）利用计量手段弄虚作假，造成商品的计量不准；（六）提供虚假的中介服务信息；（七）设置虚假的或者改变真实的商品生产日期、有效期、保质期；（八）故意损坏或者更换不需要更换的零配件；（九）被退回的商品经过翻新、修理后再销售时，隐瞒翻新、修理的情况；（十）发现提供的商品或者服务存在可能造成消费者人身、财产安全危害的缺陷，而继续提供商品或者服务；（十一）法律、法规规定的其他欺诈消费者行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_25aa9dd86caf_29 : Rule :=
  ⟨"禁止经营者采取下列手段欺诈消费者：", .prohibited, ["掺杂、掺假，以假充真、以次充好，以不合格产品冒充合格产品", "假冒注册商标，伪造质量认证标志，假冒产地，冒用知名商品特有名称、包装、装潢或者他人厂名、厂址", "以虚假的价格、广告、说明、标准、样品、现场演示、有奖销售等方式诱导消费者", "雇佣他人以虚假购买或者使用等欺骗手段进行消费诱导", "利用计量手段弄虚作假，造成商品的计量不准", "提供虚假的中介服务信息", "设置虚假的或者改变真实的商品生产日期、有效期、保质期", "故意损坏或者更换不需要更换的零配件", "被退回的商品经过翻新、修理后再销售时，隐瞒翻新、修理的情况", "发现提供的商品或者服务存在可能造成消费者人身、财产安全危害的缺陷，而继续提供商品或者服务", "法律、法规规定的其他欺诈消费者行为"]⟩
theorem rule_25aa9dd86caf_29 (e : Evidence) :
    confirmed check_25aa9dd86caf_29 e = true ↔ e.sameCase = true ∧ e.common check_25aa9dd86caf_29.head = .yes ∧
      (∃ s ∈ check_25aa9dd86caf_29.items, matched check_25aa9dd86caf_29 e s = true) ∧
      (requiresAll check_25aa9dd86caf_29.mode = true → ∀ s ∈ check_25aa9dd86caf_29.items, accounted check_25aa9dd86caf_29 e s = true) :=
  confirmed_iff check_25aa9dd86caf_29 e
set_option maxRecDepth 4096 in
example : tests check_25aa9dd86caf_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第二十条（节选）　有关部门应当推进下列生态环境保护设施向公众开放，提供生态环境教育服务：（一）环境监测设施、城市污水处理设施、城市生活垃圾处理设施、危险废物和废弃电器电子产品处理设施；（二）其他按照国家要求向社会开放的生态环境保护设施。
连续编号分项核对·列举事项的分项归属
-/
def check_23eba352c589_20 : Rule :=
  ⟨"有关部门应当推进下列生态环境保护设施向公众开放，提供生态环境教育服务：", .candidate, ["环境监测设施、城市污水处理设施、城市生活垃圾处理设施、危险废物和废弃电器电子产品处理设施", "其他按照国家要求向社会开放的生态环境保护设施"]⟩
theorem rule_23eba352c589_20 (e : Evidence) :
    confirmed check_23eba352c589_20 e = true ↔ e.sameCase = true ∧ e.common check_23eba352c589_20.head = .yes ∧
      (∃ s ∈ check_23eba352c589_20.items, matched check_23eba352c589_20 e s = true) ∧
      (requiresAll check_23eba352c589_20.mode = true → ∀ s ∈ check_23eba352c589_20.items, accounted check_23eba352c589_20 e s = true) :=
  confirmed_iff check_23eba352c589_20 e
set_option maxRecDepth 4096 in
example : tests check_23eba352c589_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第三十三条（节选）　生活垃圾应当按照下列要求进行分类处理：（一）厨余垃圾采用生化处理等方式进行资源化利用或者无害化处理；（二）可回收物交由资源化利用企业进行回收利用；（三）有害垃圾按照国家有关规定进行无害化处理；（四）其他垃圾采用焚烧等方式进行无害化处理。
连续编号分项核对·列举事项的分项归属
-/
def check_97e8557f0368_33 : Rule :=
  ⟨"生活垃圾应当按照下列要求进行分类处理：", .candidate, ["厨余垃圾采用生化处理等方式进行资源化利用或者无害化处理", "可回收物交由资源化利用企业进行回收利用", "有害垃圾按照国家有关规定进行无害化处理", "其他垃圾采用焚烧等方式进行无害化处理"]⟩
theorem rule_97e8557f0368_33 (e : Evidence) :
    confirmed check_97e8557f0368_33 e = true ↔ e.sameCase = true ∧ e.common check_97e8557f0368_33.head = .yes ∧
      (∃ s ∈ check_97e8557f0368_33.items, matched check_97e8557f0368_33 e s = true) ∧
      (requiresAll check_97e8557f0368_33.mode = true → ∀ s ∈ check_97e8557f0368_33.items, accounted check_97e8557f0368_33 e s = true) :=
  confirmed_iff check_97e8557f0368_33 e
set_option maxRecDepth 4096 in
example : tests check_97e8557f0368_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第五十四条（节选）　自然人、法人和非法人组织有知识产权严重失信行为的，有关部门和单位自其发生严重失信行为之日起三年内，按照国家和本市有关规定采取下列联合惩戒措施：（一）禁止或者限制其承接政府投资项目、参加政府采购和招标投标；（二）禁止或者限制其享受有关费用减免、政府资金扶持等优惠政策；（三）取消其进入知识产权快速授权、快速维权通道资格；（四）取消其参加政府知识产权表彰、奖励的评比资格；（五）国家和本市规定的其他惩戒措施。
连续编号分项核对·列举事项的分项归属
-/
def check_9845eba9a994_54 : Rule :=
  ⟨"自然人、法人和非法人组织有知识产权严重失信行为的，有关部门和单位自其发生严重失信行为之日起三年内，按照国家和本市有关规定采取下列联合惩戒措施：", .candidate, ["禁止或者限制其承接政府投资项目、参加政府采购和招标投标", "禁止或者限制其享受有关费用减免、政府资金扶持等优惠政策", "取消其进入知识产权快速授权、快速维权通道资格", "取消其参加政府知识产权表彰、奖励的评比资格", "国家和本市规定的其他惩戒措施"]⟩
theorem rule_9845eba9a994_54 (e : Evidence) :
    confirmed check_9845eba9a994_54 e = true ↔ e.sameCase = true ∧ e.common check_9845eba9a994_54.head = .yes ∧
      (∃ s ∈ check_9845eba9a994_54.items, matched check_9845eba9a994_54 e s = true) ∧
      (requiresAll check_9845eba9a994_54.mode = true → ∀ s ∈ check_9845eba9a994_54.items, accounted check_9845eba9a994_54 e s = true) :=
  confirmed_iff check_9845eba9a994_54 e
set_option maxRecDepth 4096 in
example : tests check_9845eba9a994_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第三十三条（节选）　发展改革部门对管道保护进行监督检查，可以行使下列职权：（一）进入现场进行检查，查阅、复制管道保护有关的记录和其他资料，向有关单位和人员了解情况；（二）对检查中发现的不符合管道保护要求的违法行为，当场予以纠正或者要求限期改正；（三）对检查中发现的事故隐患，确定能够立即排除的，责令立即排除；因条件限制无法立即排除的，责令限期排除；（四）法律、法规、规章规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_90dd59f693af_33 : Rule :=
  ⟨"发展改革部门对管道保护进行监督检查，可以行使下列职权：", .candidate, ["进入现场进行检查，查阅、复制管道保护有关的记录和其他资料，向有关单位和人员了解情况", "对检查中发现的不符合管道保护要求的违法行为，当场予以纠正或者要求限期改正", "对检查中发现的事故隐患，确定能够立即排除的，责令立即排除；因条件限制无法立即排除的，责令限期排除", "法律、法规、规章规定的其他职权"]⟩
theorem rule_90dd59f693af_33 (e : Evidence) :
    confirmed check_90dd59f693af_33 e = true ↔ e.sameCase = true ∧ e.common check_90dd59f693af_33.head = .yes ∧
      (∃ s ∈ check_90dd59f693af_33.items, matched check_90dd59f693af_33 e s = true) ∧
      (requiresAll check_90dd59f693af_33.mode = true → ∀ s ∈ check_90dd59f693af_33.items, accounted check_90dd59f693af_33 e s = true) :=
  confirmed_iff check_90dd59f693af_33 e
set_option maxRecDepth 4096 in
example : tests check_90dd59f693af_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第十五条（节选）　开采下列矿产资源，由市地质矿产主管部门登记、审批、颁发许可证：（一）国务院地质矿产主管部门审批范围以外，可供开采的矿产储量为中型、小型的矿产资源；（二）国务院地质矿产主管部门授权市地质矿产主管部门审批登记的矿产资源；（三）跨区行政区域的矿产资源。
连续编号分项核对·列举事项的分项归属
-/
def check_f9fb3963a707_15 : Rule :=
  ⟨"开采下列矿产资源，由市地质矿产主管部门登记、审批、颁发许可证：", .candidate, ["国务院地质矿产主管部门审批范围以外，可供开采的矿产储量为中型、小型的矿产资源", "国务院地质矿产主管部门授权市地质矿产主管部门审批登记的矿产资源", "跨区行政区域的矿产资源"]⟩
theorem rule_f9fb3963a707_15 (e : Evidence) :
    confirmed check_f9fb3963a707_15 e = true ↔ e.sameCase = true ∧ e.common check_f9fb3963a707_15.head = .yes ∧
      (∃ s ∈ check_f9fb3963a707_15.items, matched check_f9fb3963a707_15 e s = true) ∧
      (requiresAll check_f9fb3963a707_15.mode = true → ∀ s ∈ check_f9fb3963a707_15.items, accounted check_f9fb3963a707_15 e s = true) :=
  confirmed_iff check_f9fb3963a707_15 e
set_option maxRecDepth 4096 in
example : tests check_f9fb3963a707_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第十六条（节选）　开采下列矿产资源，由区地质矿产主管部门登记、审批、颁发许可证：（一）零星分散的矿产资源；（二）只能用作普通建筑材料的砂、石、粘土等矿产资源；（三）市地质矿产主管部门授权区地质矿产主管部门审批登记的矿产资源。
连续编号分项核对·列举事项的分项归属
-/
def check_f9fb3963a707_16 : Rule :=
  ⟨"开采下列矿产资源，由区地质矿产主管部门登记、审批、颁发许可证：", .candidate, ["零星分散的矿产资源", "只能用作普通建筑材料的砂、石、粘土等矿产资源", "市地质矿产主管部门授权区地质矿产主管部门审批登记的矿产资源"]⟩
theorem rule_f9fb3963a707_16 (e : Evidence) :
    confirmed check_f9fb3963a707_16 e = true ↔ e.sameCase = true ∧ e.common check_f9fb3963a707_16.head = .yes ∧
      (∃ s ∈ check_f9fb3963a707_16.items, matched check_f9fb3963a707_16 e s = true) ∧
      (requiresAll check_f9fb3963a707_16.mode = true → ∀ s ∈ check_f9fb3963a707_16.items, accounted check_f9fb3963a707_16 e s = true) :=
  confirmed_iff check_f9fb3963a707_16 e
set_option maxRecDepth 4096 in
example : tests check_f9fb3963a707_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第二十八条（节选）　市和区人民政府采取以下措施促进科技型企业发展：（一）制定科技型企业发展规划；（二）建立科技型企业发展专项资金；（三）开展科技型企业评价；（四）建设科技型企业服务网络平台；（五）加强对科技型企业科技创新的培训与服务；（六）加强对科技型企业科技创新的引导和指导。
连续编号分项核对·列举事项的分项归属
-/
def check_31d3ab42cd18_28 : Rule :=
  ⟨"市和区人民政府采取以下措施促进科技型企业发展：", .candidate, ["制定科技型企业发展规划", "建立科技型企业发展专项资金", "开展科技型企业评价", "建设科技型企业服务网络平台", "加强对科技型企业科技创新的培训与服务", "加强对科技型企业科技创新的引导和指导"]⟩
theorem rule_31d3ab42cd18_28 (e : Evidence) :
    confirmed check_31d3ab42cd18_28 e = true ↔ e.sameCase = true ∧ e.common check_31d3ab42cd18_28.head = .yes ∧
      (∃ s ∈ check_31d3ab42cd18_28.items, matched check_31d3ab42cd18_28 e s = true) ∧
      (requiresAll check_31d3ab42cd18_28.mode = true → ∀ s ∈ check_31d3ab42cd18_28.items, accounted check_31d3ab42cd18_28 e s = true) :=
  confirmed_iff check_31d3ab42cd18_28 e
set_option maxRecDepth 4096 in
example : tests check_31d3ab42cd18_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第四十二条（节选）　引进的创新创业领军人才可以享受以下待遇：（一）优先推荐申报国家相关科学技术计划项目；（二）市级科学技术计划优先支持由创新创业领军人才领衔实施的科学技术研究开发和成果转化项目；（三）优先推荐申报享受政府特殊津贴专家或者其他荣誉称号；（四）优先解决子女入学、入托等事宜。
连续编号分项核对·列举事项的分项归属
-/
def check_31d3ab42cd18_42 : Rule :=
  ⟨"引进的创新创业领军人才可以享受以下待遇：", .candidate, ["优先推荐申报国家相关科学技术计划项目", "市级科学技术计划优先支持由创新创业领军人才领衔实施的科学技术研究开发和成果转化项目", "优先推荐申报享受政府特殊津贴专家或者其他荣誉称号", "优先解决子女入学、入托等事宜"]⟩
theorem rule_31d3ab42cd18_42 (e : Evidence) :
    confirmed check_31d3ab42cd18_42 e = true ↔ e.sameCase = true ∧ e.common check_31d3ab42cd18_42.head = .yes ∧
      (∃ s ∈ check_31d3ab42cd18_42.items, matched check_31d3ab42cd18_42 e s = true) ∧
      (requiresAll check_31d3ab42cd18_42.mode = true → ∀ s ∈ check_31d3ab42cd18_42.items, accounted check_31d3ab42cd18_42 e s = true) :=
  confirmed_iff check_31d3ab42cd18_42 e
set_option maxRecDepth 4096 in
example : tests check_31d3ab42cd18_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第十七条（节选）　绿色生态屏障管控地区内禁止从事下列活动：（一）盗伐、滥伐林木，毁坏植被；（二）开（围）垦、填埋或者排干自然湿地；（三）永久性截断自然湿地水源；（四）擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物；（五）破坏野生动物栖息地，滥捕滥采野生动植物；（六）擅自放牧、捕捞、放生；（七）其他违反法律、法规破坏生态功能的活动。
连续编号分项核对·列举禁令的行为命中
-/
def check_61ba3e15cbbf_17 : Rule :=
  ⟨"绿色生态屏障管控地区内禁止从事下列活动：", .prohibited, ["盗伐、滥伐林木，毁坏植被", "开（围）垦、填埋或者排干自然湿地", "永久性截断自然湿地水源", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物", "破坏野生动物栖息地，滥捕滥采野生动植物", "擅自放牧、捕捞、放生", "其他违反法律、法规破坏生态功能的活动"]⟩
theorem rule_61ba3e15cbbf_17 (e : Evidence) :
    confirmed check_61ba3e15cbbf_17 e = true ↔ e.sameCase = true ∧ e.common check_61ba3e15cbbf_17.head = .yes ∧
      (∃ s ∈ check_61ba3e15cbbf_17.items, matched check_61ba3e15cbbf_17 e s = true) ∧
      (requiresAll check_61ba3e15cbbf_17.mode = true → ∀ s ∈ check_61ba3e15cbbf_17.items, accounted check_61ba3e15cbbf_17 e s = true) :=
  confirmed_iff check_61ba3e15cbbf_17 e
set_option maxRecDepth 4096 in
example : tests check_61ba3e15cbbf_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第二十四条（节选）　本市建立健全教育资历框架，拓宽技术技能人才培养成长通道，具体实行下列制度：（一）学历证书、其他学业证书、培训证书、职业资格证书和职业技能等级证书制度；（二）职业教育与普通教育课程互认、学习成果等值互换制度；（三）学分银行制度。
连续编号分项核对·列举事项的分项归属
-/
def check_8b2b9d4ca953_24 : Rule :=
  ⟨"本市建立健全教育资历框架，拓宽技术技能人才培养成长通道，具体实行下列制度：", .candidate, ["学历证书、其他学业证书、培训证书、职业资格证书和职业技能等级证书制度", "职业教育与普通教育课程互认、学习成果等值互换制度", "学分银行制度"]⟩
theorem rule_8b2b9d4ca953_24 (e : Evidence) :
    confirmed check_8b2b9d4ca953_24 e = true ↔ e.sameCase = true ∧ e.common check_8b2b9d4ca953_24.head = .yes ∧
      (∃ s ∈ check_8b2b9d4ca953_24.items, matched check_8b2b9d4ca953_24 e s = true) ∧
      (requiresAll check_8b2b9d4ca953_24.mode = true → ∀ s ∈ check_8b2b9d4ca953_24.items, accounted check_8b2b9d4ca953_24 e s = true) :=
  confirmed_iff check_8b2b9d4ca953_24 e
set_option maxRecDepth 4096 in
example : tests check_8b2b9d4ca953_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第二十七条（节选）　见义勇为协会在公安机关指导下，做好以下工作：（一）协助人民政府对见义勇为人员表彰奖励；（二）协助见义勇为人员办理相关权益保障事宜；（三）走访、慰问见义勇为伤残人员和牺牲人员遗属；（四）慰问和帮扶生活困难见义勇为人员家庭；（五）宣传见义勇为典型事迹。
连续编号分项核对·列举事项的分项归属
-/
def check_43572fc1f7f1_27 : Rule :=
  ⟨"见义勇为协会在公安机关指导下，做好以下工作：", .candidate, ["协助人民政府对见义勇为人员表彰奖励", "协助见义勇为人员办理相关权益保障事宜", "走访、慰问见义勇为伤残人员和牺牲人员遗属", "慰问和帮扶生活困难见义勇为人员家庭", "宣传见义勇为典型事迹"]⟩
theorem rule_43572fc1f7f1_27 (e : Evidence) :
    confirmed check_43572fc1f7f1_27 e = true ↔ e.sameCase = true ∧ e.common check_43572fc1f7f1_27.head = .yes ∧
      (∃ s ∈ check_43572fc1f7f1_27.items, matched check_43572fc1f7f1_27 e s = true) ∧
      (requiresAll check_43572fc1f7f1_27.mode = true → ∀ s ∈ check_43572fc1f7f1_27.items, accounted check_43572fc1f7f1_27 e s = true) :=
  confirmed_iff check_43572fc1f7f1_27 e
set_option maxRecDepth 4096 in
example : tests check_43572fc1f7f1_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第二十九条（节选）　见义勇为人员奖励和保护经费用于下列事项：（一）表彰、奖励、慰问见义勇为人员；（二）见义勇为负伤人员治疗费用和补助；（三）见义勇为人员家庭生活困难补助；（四）组织开展见义勇为宣传活动；（五）按照规定可以列支的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_43572fc1f7f1_29 : Rule :=
  ⟨"见义勇为人员奖励和保护经费用于下列事项：", .candidate, ["表彰、奖励、慰问见义勇为人员", "见义勇为负伤人员治疗费用和补助", "见义勇为人员家庭生活困难补助", "组织开展见义勇为宣传活动", "按照规定可以列支的其他费用"]⟩
theorem rule_43572fc1f7f1_29 (e : Evidence) :
    confirmed check_43572fc1f7f1_29 e = true ↔ e.sameCase = true ∧ e.common check_43572fc1f7f1_29.head = .yes ∧
      (∃ s ∈ check_43572fc1f7f1_29.items, matched check_43572fc1f7f1_29 e s = true) ∧
      (requiresAll check_43572fc1f7f1_29.mode = true → ∀ s ∈ check_43572fc1f7f1_29.items, accounted check_43572fc1f7f1_29 e s = true) :=
  confirmed_iff check_43572fc1f7f1_29 e
set_option maxRecDepth 4096 in
example : tests check_43572fc1f7f1_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第五十五条（节选）　驾驶机动车上道路通行，有下列情形之一的，由公安机关交通管理部门予以处罚：（一）未规范使用安全带的；（二）在道路停车泊位内停放时，车身超出停车泊位的；（三）浏览电子设备，手持接听、拨打电话等妨碍安全驾驶的；（四）在同方向划有两条以上机动车道的道路上，公共汽车、低速载货汽车、三轮汽车、摩托车、轮式专用机械车、牵引机动车未在最右侧机动车道行驶的；（五）设有主路、辅路的道路上，低速载货汽车、三轮汽车、摩托车、轮式专用机械车、牵引机动车未在辅路上行驶的；（六）未在停车场或者交通标志、标线指示的道路停车泊位等规定地点停放的；（七）牵引除挂车、故障车以外的其他车辆或者物品的；（八）驾驶摩托车在市人民政府禁止通行区域内行驶的；（九）未主动避让执行紧急任务的警车、消防车、救护车、工程救险车的。
连续编号分项核对·择一事由的触发
-/
def check_a97898b6f428_55 : Rule :=
  ⟨"驾驶机动车上道路通行，有下列情形之一的，由公安机关交通管理部门予以处罚：", .reason, ["未规范使用安全带的", "在道路停车泊位内停放时，车身超出停车泊位的", "浏览电子设备，手持接听、拨打电话等妨碍安全驾驶的", "在同方向划有两条以上机动车道的道路上，公共汽车、低速载货汽车、三轮汽车、摩托车、轮式专用机械车、牵引机动车未在最右侧机动车道行驶的", "设有主路、辅路的道路上，低速载货汽车、三轮汽车、摩托车、轮式专用机械车、牵引机动车未在辅路上行驶的", "未在停车场或者交通标志、标线指示的道路停车泊位等规定地点停放的", "牵引除挂车、故障车以外的其他车辆或者物品的", "驾驶摩托车在市人民政府禁止通行区域内行驶的", "未主动避让执行紧急任务的警车、消防车、救护车、工程救险车的"]⟩
theorem rule_a97898b6f428_55 (e : Evidence) :
    confirmed check_a97898b6f428_55 e = true ↔ e.sameCase = true ∧ e.common check_a97898b6f428_55.head = .yes ∧
      (∃ s ∈ check_a97898b6f428_55.items, matched check_a97898b6f428_55 e s = true) ∧
      (requiresAll check_a97898b6f428_55.mode = true → ∀ s ∈ check_a97898b6f428_55.items, accounted check_a97898b6f428_55 e s = true) :=
  confirmed_iff check_a97898b6f428_55 e
set_option maxRecDepth 4096 in
example : tests check_a97898b6f428_55 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第五十六条（节选）　驾驶非机动车上道路通行，有下列情形之一的，由公安机关交通管理部门处警告或者五十元罚款：（一）进入高速公路、城市快速路的；（二）违反规定载人的；（三）在非机动车上安装或者使用遮雨（阳）篷、高音喇叭、挂架等妨碍交通安全的装置的；（四）实施浏览电子设备，手持接听、拨打电话等妨碍道路交通安全行为的。
连续编号分项核对·择一事由的触发
-/
def check_a97898b6f428_56 : Rule :=
  ⟨"驾驶非机动车上道路通行，有下列情形之一的，由公安机关交通管理部门处警告或者五十元罚款：", .reason, ["进入高速公路、城市快速路的", "违反规定载人的", "在非机动车上安装或者使用遮雨（阳）篷、高音喇叭、挂架等妨碍交通安全的装置的", "实施浏览电子设备，手持接听、拨打电话等妨碍道路交通安全行为的"]⟩
theorem rule_a97898b6f428_56 (e : Evidence) :
    confirmed check_a97898b6f428_56 e = true ↔ e.sameCase = true ∧ e.common check_a97898b6f428_56.head = .yes ∧
      (∃ s ∈ check_a97898b6f428_56.items, matched check_a97898b6f428_56 e s = true) ∧
      (requiresAll check_a97898b6f428_56.mode = true → ∀ s ∈ check_a97898b6f428_56.items, accounted check_a97898b6f428_56 e s = true) :=
  confirmed_iff check_a97898b6f428_56 e
set_option maxRecDepth 4096 in
example : tests check_a97898b6f428_56 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第三十二条（节选）　在旱情紧急情况下，市或者区防汛抗旱指挥机构应当按照优先保障城乡居民基本生活用水的原则，采取以下应急措施：（一）核减用水计划和供水指标；（二）暂停洗车、洗浴等服务业用水和高耗水工业用水；（三）对机关、企事业单位、居民用水实行定时、定点、限量供应；（四）启动城市应急后备水源；（五）统一对地表水、地下水、再生水、淡化后海水等水源进行调配；（六）组织车辆实行人工送水；（七）临时设置抽水泵站，开挖输水渠道，应急打井，建蓄水池；（八）必要时封堵有关排水、排污口门，保护水源水质；（九）其他应急措施。
连续编号分项核对·列举事项的分项归属
-/
def check_9a1738c56eb8_32 : Rule :=
  ⟨"在旱情紧急情况下，市或者区防汛抗旱指挥机构应当按照优先保障城乡居民基本生活用水的原则，采取以下应急措施：", .candidate, ["核减用水计划和供水指标", "暂停洗车、洗浴等服务业用水和高耗水工业用水", "对机关、企事业单位、居民用水实行定时、定点、限量供应", "启动城市应急后备水源", "统一对地表水、地下水、再生水、淡化后海水等水源进行调配", "组织车辆实行人工送水", "临时设置抽水泵站，开挖输水渠道，应急打井，建蓄水池", "必要时封堵有关排水、排污口门，保护水源水质", "其他应急措施"]⟩
theorem rule_9a1738c56eb8_32 (e : Evidence) :
    confirmed check_9a1738c56eb8_32 e = true ↔ e.sameCase = true ∧ e.common check_9a1738c56eb8_32.head = .yes ∧
      (∃ s ∈ check_9a1738c56eb8_32.items, matched check_9a1738c56eb8_32 e s = true) ∧
      (requiresAll check_9a1738c56eb8_32.mode = true → ∀ s ∈ check_9a1738c56eb8_32.items, accounted check_9a1738c56eb8_32 e s = true) :=
  confirmed_iff check_9a1738c56eb8_32 e
set_option maxRecDepth 4096 in
example : tests check_9a1738c56eb8_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第二条（节选）　本规定所称校园欺凌是指，发生在本市中小学校、中等职业学校和普通高等学校（以下简称学校）校园内外、学生之间，一方利用体能、人数或者家庭背景等条件，蛮横霸道、恃强凌弱,通过以下方式蓄意或者恶意实施欺负、侮辱，侵害另一方身体、精神和财物的行为：（一）在班级等集体中实施歧视、孤立、排挤的；（二）多次对特定学生进行恐吓、谩骂、讥讽的；（三）多次索要财物的；（四）多次毁损、污损特定学生的文具、衣物等物品的；（五）实施殴打、体罚、污损身体等行为的；（六）记录、录制、散布实施欺凌过程的文字、音频、视频等信息的；（七）法律法规规定的其他欺凌行为。
连续编号分项核对·列举事项的分项归属
-/
def check_7c815777aa26_2 : Rule :=
  ⟨"本规定所称校园欺凌是指，发生在本市中小学校、中等职业学校和普通高等学校（以下简称学校）校园内外、学生之间，一方利用体能、人数或者家庭背景等条件，蛮横霸道、恃强凌弱,通过以下方式蓄意或者恶意实施欺负、侮辱，侵害另一方身体、精神和财物的行为：", .candidate, ["在班级等集体中实施歧视、孤立、排挤的", "多次对特定学生进行恐吓、谩骂、讥讽的", "多次索要财物的", "多次毁损、污损特定学生的文具、衣物等物品的", "实施殴打、体罚、污损身体等行为的", "记录、录制、散布实施欺凌过程的文字、音频、视频等信息的", "法律法规规定的其他欺凌行为"]⟩
theorem rule_7c815777aa26_2 (e : Evidence) :
    confirmed check_7c815777aa26_2 e = true ↔ e.sameCase = true ∧ e.common check_7c815777aa26_2.head = .yes ∧
      (∃ s ∈ check_7c815777aa26_2.items, matched check_7c815777aa26_2 e s = true) ∧
      (requiresAll check_7c815777aa26_2.mode = true → ∀ s ∈ check_7c815777aa26_2.items, accounted check_7c815777aa26_2 e s = true) :=
  confirmed_iff check_7c815777aa26_2 e
set_option maxRecDepth 4096 in
example : tests check_7c815777aa26_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第四条（节选）　园区发展下列高新技术，并使其形成产业：（一）微电子科学和电子信息技术；（二）空间科学和航空航天技术；（三）光电子科学和光机电一体化技术；（四）生命科学和生物工程技术；（五）材料科学和新材料技术；（六）能源科学和新能源、高效节能技术；（七）生态科学和环境保护技术；（八）地球科学和海洋工程技术；（九）基本物质科学和辐射技术；（十）医学科学和生物医学工程；（十一）其他高新技术和在传统产业上应用的新工艺、新技术。
连续编号分项核对·列举事项的分项归属
-/
def check_680d457bf860_4 : Rule :=
  ⟨"园区发展下列高新技术，并使其形成产业：", .candidate, ["微电子科学和电子信息技术", "空间科学和航空航天技术", "光电子科学和光机电一体化技术", "生命科学和生物工程技术", "材料科学和新材料技术", "能源科学和新能源、高效节能技术", "生态科学和环境保护技术", "地球科学和海洋工程技术", "基本物质科学和辐射技术", "医学科学和生物医学工程", "其他高新技术和在传统产业上应用的新工艺、新技术"]⟩
theorem rule_680d457bf860_4 (e : Evidence) :
    confirmed check_680d457bf860_4 e = true ↔ e.sameCase = true ∧ e.common check_680d457bf860_4.head = .yes ∧
      (∃ s ∈ check_680d457bf860_4.items, matched check_680d457bf860_4 e s = true) ∧
      (requiresAll check_680d457bf860_4.mode = true → ∀ s ∈ check_680d457bf860_4.items, accounted check_680d457bf860_4 e s = true) :=
  confirmed_iff check_680d457bf860_4 e
set_option maxRecDepth 4096 in
example : tests check_680d457bf860_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
