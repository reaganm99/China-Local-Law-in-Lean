import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第二十一条（节选）　市人民政府、桥西区人民政府应当制定相关产业政策和业态规划布局，引导经营单位和个人在指定范围和地点从事经营活动。
并列两项任务
-/
def check_31bb5a12b321_21 : Rule := ⟨"市人民政府、桥西区人民政府", "制定相关产业政策和业态规划布局", "引导经营单位和个人在指定范围和地点从事经营活动", []⟩
theorem rule_31bb5a12b321_21 (x : Record) :
    review check_31bb5a12b321_21 x = .missing ↔ gap check_31bb5a12b321_21 x :=
  missing_iff check_31bb5a12b321_21 x
example : tests check_31bb5a12b321_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第十一条（节选）　市、县级人民政府应当加强本区域取水井管理，建立取水井信息管理系统。
并列两项任务
-/
def check_cbef9b900c60_11 : Rule := ⟨"市、县级人民政府", "加强本区域取水井管理", "建立取水井信息管理系统", []⟩
theorem rule_cbef9b900c60_11 (x : Record) :
    review check_cbef9b900c60_11 x = .missing ↔ gap check_cbef9b900c60_11 x :=
  missing_iff check_cbef9b900c60_11 x
example : tests check_cbef9b900c60_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第二十四条（节选）　市、县级城市园林绿化行政主管部门应当创新城市园林绿化市场管理方式，健全园林绿化企业业绩评价机制，建立守信激励、失信惩戒等企业信用管理制度，加强事中事后监管，维护市场公平竞争秩序。
并列五项任务
-/
def check_61063d1d4b35_24 : Rule := ⟨"市、县级城市园林绿化行政主管部门", "创新城市园林绿化市场管理方式", "健全园林绿化企业业绩评价机制", ["建立守信激励、失信惩戒等企业信用管理制度", "加强事中事后监管", "维护市场公平竞争秩序"]⟩
theorem rule_61063d1d4b35_24 (x : Record) :
    review check_61063d1d4b35_24 x = .missing ↔ gap check_61063d1d4b35_24 x :=
  missing_iff check_61063d1d4b35_24 x
example : tests check_61063d1d4b35_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第八条（节选）　安全生产协会组织和中介服务机构应当加强行业自律和诚信建设，建立健全行业规范，并接受有关部门的指导和监督。
并列三项任务
-/
def check_6bddf5aebdfd_8 : Rule := ⟨"安全生产协会组织和中介服务机构", "加强行业自律和诚信建设", "建立健全行业规范", ["并接受有关部门的指导和监督"]⟩
theorem rule_6bddf5aebdfd_8 (x : Record) :
    review check_6bddf5aebdfd_8 x = .missing ↔ gap check_6bddf5aebdfd_8 x :=
  missing_iff check_6bddf5aebdfd_8 x
example : tests check_6bddf5aebdfd_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第七条（节选）　快递企业应当加强职业操守、心理健康、服务规范、作业规范、安全生产、车辆安全驾驶等方面的教育和培训，支持从业人员参与快递工程专业职称评审。
并列两项任务
-/
def check_8b7e3df0e11c_7 : Rule := ⟨"快递企业", "加强职业操守、心理健康、服务规范、作业规范、安全生产、车辆安全驾驶等方面的教育和培训", "支持从业人员参与快递工程专业职称评审", []⟩
theorem rule_8b7e3df0e11c_7 (x : Record) :
    review check_8b7e3df0e11c_7 x = .missing ↔ gap check_8b7e3df0e11c_7 x :=
  missing_iff check_8b7e3df0e11c_7 x
example : tests check_8b7e3df0e11c_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第十七条（节选）　市、县（区）人民政府及其有关部门、精神文明建设委员会及其办事机构应当建立健全文明创建评选制度，定期组织开展文明创建活动，引导和促进文明行为。
并列三项任务
-/
def check_29ecb65061d1_17 : Rule := ⟨"市、县（区）人民政府及其有关部门、精神文明建设委员会及其办事机构", "建立健全文明创建评选制度", "定期组织开展文明创建活动", ["引导和促进文明行为"]⟩
theorem rule_29ecb65061d1_17 (x : Record) :
    review check_29ecb65061d1_17 x = .missing ↔ gap check_29ecb65061d1_17 x :=
  missing_iff check_29ecb65061d1_17 x
example : tests check_29ecb65061d1_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第七条（节选）　市、县（区）人民政府应当加大停车场建设的投入，并引导多元化投资，推广政府和社会资本合作模式建设公共停车场。
并列三项任务
-/
def check_7ffe1730425c_7 : Rule := ⟨"市、县（区）人民政府", "加大停车场建设的投入", "并引导多元化投资", ["推广政府和社会资本合作模式建设公共停车场"]⟩
theorem rule_7ffe1730425c_7 (x : Record) :
    review check_7ffe1730425c_7 x = .missing ↔ gap check_7ffe1730425c_7 x :=
  missing_iff check_7ffe1730425c_7 x
example : tests check_7ffe1730425c_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第五条（节选）　市、县级人民政府应当加强气候资源探测基础设施和站网的规划、建设，保护气候资源探测环境，提高气候资源监测能力。
并列三项任务
-/
def check_cdee6ecf3ff7_5 : Rule := ⟨"市、县级人民政府", "加强气候资源探测基础设施和站网的规划、建设", "保护气候资源探测环境", ["提高气候资源监测能力"]⟩
theorem rule_cdee6ecf3ff7_5 (x : Record) :
    review check_cdee6ecf3ff7_5 x = .missing ↔ gap check_cdee6ecf3ff7_5 x :=
  missing_iff check_cdee6ecf3ff7_5 x
example : tests check_cdee6ecf3ff7_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第十三条（节选）　市、县级人民政府应当协调具有气候可行性论证相关审批权限的部门与气象主管机构建立协作机制，加强对气候可行性论证工作的管理。
并列两项任务
-/
def check_cdee6ecf3ff7_13 : Rule := ⟨"市、县级人民政府", "协调具有气候可行性论证相关审批权限的部门与气象主管机构建立协作机制", "加强对气候可行性论证工作的管理", []⟩
theorem rule_cdee6ecf3ff7_13 (x : Record) :
    review check_cdee6ecf3ff7_13 x = .missing ↔ gap check_cdee6ecf3ff7_13 x :=
  missing_iff check_cdee6ecf3ff7_13 x
example : tests check_cdee6ecf3ff7_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第二十条（节选）　市、县级人民政府应当加强人工影响天气能力建设，建立健全跨行政区域人工影响天气合作机制，提高云水资源开发利用能力。
并列三项任务
-/
def check_cdee6ecf3ff7_20 : Rule := ⟨"市、县级人民政府", "加强人工影响天气能力建设", "建立健全跨行政区域人工影响天气合作机制", ["提高云水资源开发利用能力"]⟩
theorem rule_cdee6ecf3ff7_20 (x : Record) :
    review check_cdee6ecf3ff7_20 x = .missing ↔ gap check_cdee6ecf3ff7_20 x :=
  missing_iff check_cdee6ecf3ff7_20 x
example : tests check_cdee6ecf3ff7_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第二十一条（节选）　市、县级人民政府应当加强海绵城市建设，提高城市基础设施建设的系统性。
并列两项任务
-/
def check_cdee6ecf3ff7_21 : Rule := ⟨"市、县级人民政府", "加强海绵城市建设", "提高城市基础设施建设的系统性", []⟩
theorem rule_cdee6ecf3ff7_21 (x : Record) :
    review check_cdee6ecf3ff7_21 x = .missing ↔ gap check_cdee6ecf3ff7_21 x :=
  missing_iff check_cdee6ecf3ff7_21 x
example : tests check_cdee6ecf3ff7_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第十七条（节选）　市、县级人民政府及其有关部门应当加强污水处理设施建设，提高污水收集和处理效率；
并列两项任务
-/
def check_2d43a677dec4_17 : Rule := ⟨"市、县级人民政府及其有关部门", "加强污水处理设施建设", "提高污水收集和处理效率", []⟩
theorem rule_2d43a677dec4_17 (x : Record) :
    review check_2d43a677dec4_17 x = .missing ↔ gap check_2d43a677dec4_17 x :=
  missing_iff check_2d43a677dec4_17 x
example : tests check_2d43a677dec4_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第五十条（节选）　市住房和城乡建设主管部门应当发布住宅小区物业服务项目清单，明确物业服务内容和标准。
并列两项任务
-/
def check_499e39475d2a_50 : Rule := ⟨"市住房和城乡建设主管部门", "发布住宅小区物业服务项目清单", "明确物业服务内容和标准", []⟩
theorem rule_499e39475d2a_50 (x : Record) :
    review check_499e39475d2a_50 x = .missing ↔ gap check_499e39475d2a_50 x :=
  missing_iff check_499e39475d2a_50 x
example : tests check_499e39475d2a_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第四条（节选）　市、县级人民政府应当支持生活垃圾分类新技术、新工艺、新材料、新装备的开发和推广应用，运用信息网络等科技手段提高生活垃圾分类覆盖率和智能化水平。
并列两项任务
-/
def check_1f51a4a674b7_4 : Rule := ⟨"市、县级人民政府", "支持生活垃圾分类新技术、新工艺、新材料、新装备的开发和推广应用", "运用信息网络等科技手段提高生活垃圾分类覆盖率和智能化水平", []⟩
theorem rule_1f51a4a674b7_4 (x : Record) :
    review check_1f51a4a674b7_4 x = .missing ↔ gap check_1f51a4a674b7_4 x :=
  missing_iff check_1f51a4a674b7_4 x
example : tests check_1f51a4a674b7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第二十九条（节选）　市、县级人民政府林业、园林绿化、农业农村等有关部门应当支持在公益林、公共绿地的土壤改良中优先使用厨余垃圾资源化利用产品，支持符合标准的厨余垃圾资源化利用产品在农业生产领域的推广应用。
并列两项任务
-/
def check_1f51a4a674b7_29 : Rule := ⟨"市、县级人民政府林业、园林绿化、农业农村等有关部门", "支持在公益林、公共绿地的土壤改良中优先使用厨余垃圾资源化利用产品", "支持符合标准的厨余垃圾资源化利用产品在农业生产领域的推广应用", []⟩
theorem rule_1f51a4a674b7_29 (x : Record) :
    review check_1f51a4a674b7_29 x = .missing ↔ gap check_1f51a4a674b7_29 x :=
  missing_iff check_1f51a4a674b7_29 x
example : tests check_1f51a4a674b7_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市禁牧条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
原文节选
第十二条（节选）　县级人民政府农牧、林业主管部门和乡级人民政府应当加强对禁牧区域的管理，健全管护机制，落实管护责任。
并列三项任务
-/
def check_c0ec61b188f2_12 : Rule := ⟨"县级人民政府农牧、林业主管部门和乡级人民政府", "加强对禁牧区域的管理", "健全管护机制", ["落实管护责任"]⟩
theorem rule_c0ec61b188f2_12 (x : Record) :
    review check_c0ec61b188f2_12 x = .missing ↔ gap check_c0ec61b188f2_12 x :=
  missing_iff check_c0ec61b188f2_12 x
example : tests check_c0ec61b188f2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第三十三条（节选）　市、蔚县人民政府应当组织、鼓励、倡导对蔚县历史文化进行全方位、多层次的学术研究，宣传、推介蔚县历史文化名城的文化特色。
并列两项任务
-/
def check_87f7cfd59687_33 : Rule := ⟨"市、蔚县人民政府", "组织、鼓励、倡导对蔚县历史文化进行全方位、多层次的学术研究", "宣传、推介蔚县历史文化名城的文化特色", []⟩
theorem rule_87f7cfd59687_33 (x : Record) :
    review check_87f7cfd59687_33 x = .missing ↔ gap check_87f7cfd59687_33 x :=
  missing_iff check_87f7cfd59687_33 x
example : tests check_87f7cfd59687_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
