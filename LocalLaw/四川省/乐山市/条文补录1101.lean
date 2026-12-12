import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第十四条（节选）　市中区人民政府应当协调、处理凌云寺、乌尤寺管理组织与乐山大佛保护管理机构以及文物、林业、旅游等方面的关系，维护宗教和睦与社会和谐，维护宗教活动场所、宗教教职人员和信教公民的合法权益。
并列三项任务
-/
def check_97f6520b1cbd_14 : Rule := ⟨"市中区人民政府", "协调、处理凌云寺、乌尤寺管理组织与乐山大佛保护管理机构以及文物、林业、旅游等方面的关系", "维护宗教和睦与社会和谐", ["维护宗教活动场所、宗教教职人员和信教公民的合法权益"]⟩
theorem rule_97f6520b1cbd_14 (x : Record) :
    review check_97f6520b1cbd_14 x = .missing ↔ gap check_97f6520b1cbd_14 x :=
  missing_iff check_97f6520b1cbd_14 x
example : tests check_97f6520b1cbd_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文节选
第二十条（节选）　市、县级人民政府应当加强对三江岸线保护工作的监督检查，建立三江岸线保护责任制和考核评价制度。
并列两项任务
-/
def check_c5a493458b75_20 : Rule := ⟨"市、县级人民政府", "加强对三江岸线保护工作的监督检查", "建立三江岸线保护责任制和考核评价制度", []⟩
theorem rule_c5a493458b75_20 (x : Record) :
    review check_c5a493458b75_20 x = .missing ↔ gap check_c5a493458b75_20 x :=
  missing_iff check_c5a493458b75_20 x
example : tests check_c5a493458b75_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文节选
第四条（节选）　夹江县人民政府应当建立综合协调机制，统筹解决东风堰遗产保护利用工作中的重大问题。
并列两项任务
-/
def check_62cc8d957b21_4 : Rule := ⟨"夹江县人民政府", "建立综合协调机制", "统筹解决东风堰遗产保护利用工作中的重大问题", []⟩
theorem rule_62cc8d957b21_4 (x : Record) :
    review check_62cc8d957b21_4 x = .missing ↔ gap check_62cc8d957b21_4 x :=
  missing_iff check_62cc8d957b21_4 x
example : tests check_62cc8d957b21_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第二十二条（节选）　市、区人民政府应当加强社区服务场所建设，完善公共服务设施网络，配备相应的教育、医疗、养老、体育健身、文化活动、商业服务等设施。
并列三项任务
-/
def check_df4e2491fc71_22 : Rule := ⟨"市、区人民政府", "加强社区服务场所建设", "完善公共服务设施网络", ["配备相应的教育、医疗、养老、体育健身、文化活动、商业服务等设施"]⟩
theorem rule_df4e2491fc71_22 (x : Record) :
    review check_df4e2491fc71_22 x = .missing ↔ gap check_df4e2491fc71_22 x :=
  missing_iff check_df4e2491fc71_22 x
example : tests check_df4e2491fc71_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第二十五条（节选）　市、区人民政府应当建立和完善主城区规划实施常态化监管机制、行政执法联动机制、违法建设查处信息共享机制，加强对主城区规划许可事中事后监督检查；
并列两项任务
-/
def check_df4e2491fc71_25 : Rule := ⟨"市、区人民政府", "建立和完善主城区规划实施常态化监管机制、行政执法联动机制、违法建设查处信息共享机制", "加强对主城区规划许可事中事后监督检查", []⟩
theorem rule_df4e2491fc71_25 (x : Record) :
    review check_df4e2491fc71_25 x = .missing ↔ gap check_df4e2491fc71_25 x :=
  missing_iff check_df4e2491fc71_25 x
example : tests check_df4e2491fc71_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当规范住宅小区物业管理，建立物业服务企业信用评价、物业矛盾纠纷处理等机制，鼓励采用新技术、新方法提高物业管理和服务水平。
并列三项任务
-/
def check_2aaf9b5d74ea_35 : Rule := ⟨"市、县（市、区）人民政府", "规范住宅小区物业管理", "建立物业服务企业信用评价、物业矛盾纠纷处理等机制", ["鼓励采用新技术、新方法提高物业管理和服务水平"]⟩
theorem rule_2aaf9b5d74ea_35 (x : Record) :
    review check_2aaf9b5d74ea_35 x = .missing ↔ gap check_2aaf9b5d74ea_35 x :=
  missing_iff check_2aaf9b5d74ea_35 x
example : tests check_2aaf9b5d74ea_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当加强海绵城市和韧性城市建设，提高城市防灾减灾能力；
并列两项任务
-/
def check_2aaf9b5d74ea_38 : Rule := ⟨"市、县（市、区）人民政府", "加强海绵城市和韧性城市建设", "提高城市防灾减灾能力", []⟩
theorem rule_2aaf9b5d74ea_38 (x : Record) :
    review check_2aaf9b5d74ea_38 x = .missing ↔ gap check_2aaf9b5d74ea_38 x :=
  missing_iff check_2aaf9b5d74ea_38 x
example : tests check_2aaf9b5d74ea_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文节选
第八条（节选）　市、县级人民政府应当推广应用先进技术和装备，促进科技成果转化，加强信息化、智能化建设，提高扬尘污染防治科学技术水平。
并列四项任务
-/
def check_cedce146adaa_8 : Rule := ⟨"市、县级人民政府", "推广应用先进技术和装备", "促进科技成果转化", ["加强信息化、智能化建设", "提高扬尘污染防治科学技术水平"]⟩
theorem rule_cedce146adaa_8 (x : Record) :
    review check_cedce146adaa_8 x = .missing ↔ gap check_cedce146adaa_8 x :=
  missing_iff check_cedce146adaa_8 x
example : tests check_cedce146adaa_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第五条（节选）　市、县级人民政府应当完善海绵城市建设相关产业扶持政策，加强专业人才队伍建设，鼓励和支持开展相关科学研究，推广应用先进技术、材料和设备。
并列四项任务
-/
def check_0388459e1c40_5 : Rule := ⟨"市、县级人民政府", "完善海绵城市建设相关产业扶持政策", "加强专业人才队伍建设", ["鼓励和支持开展相关科学研究", "推广应用先进技术、材料和设备"]⟩
theorem rule_0388459e1c40_5 (x : Record) :
    review check_0388459e1c40_5 x = .missing ↔ gap check_0388459e1c40_5 x :=
  missing_iff check_0388459e1c40_5 x
example : tests check_0388459e1c40_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第十七条（节选）　市、县级人民政府应当推广生态养殖，扶持规模化、标准化畜禽、水产养殖，支持畜禽、水产养殖者进行标准化改造和污染防治设施建设与改造，鼓励分散养殖向集约养殖方式转变。
并列四项任务
-/
def check_5e7772b01814_17 : Rule := ⟨"市、县级人民政府", "推广生态养殖", "扶持规模化、标准化畜禽、水产养殖", ["支持畜禽、水产养殖者进行标准化改造和污染防治设施建设与改造", "鼓励分散养殖向集约养殖方式转变"]⟩
theorem rule_5e7772b01814_17 (x : Record) :
    review check_5e7772b01814_17 x = .missing ↔ gap check_5e7772b01814_17 x :=
  missing_iff check_5e7772b01814_17 x
example : tests check_5e7772b01814_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第七条（节选）　市、县（市、区）和乡（镇）人民政府应当加强集中式饮用水水源保护的宣传教育，提高社会公众自觉保护和参与治理的意识。
并列两项任务
-/
def check_ee8a81935659_7 : Rule := ⟨"市、县（市、区）和乡（镇）人民政府", "加强集中式饮用水水源保护的宣传教育", "提高社会公众自觉保护和参与治理的意识", []⟩
theorem rule_ee8a81935659_7 (x : Record) :
    review check_ee8a81935659_7 x = .missing ↔ gap check_ee8a81935659_7 x :=
  missing_iff check_ee8a81935659_7 x
example : tests check_ee8a81935659_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第二十条（节选）　市、县（市、区）人民政府应当组织环境保护、水行政、公安、交通等有关部门，设置界标、交通警示牌、宣传牌等保护区标志，建设防撞护栏、事故导流槽和应急池等设施。
并列三项任务
-/
def check_ee8a81935659_20 : Rule := ⟨"市、县（市、区）人民政府", "组织环境保护、水行政、公安、交通等有关部门", "设置界标、交通警示牌、宣传牌等保护区标志", ["建设防撞护栏、事故导流槽和应急池等设施"]⟩
theorem rule_ee8a81935659_20 (x : Record) :
    review check_ee8a81935659_20 x = .missing ↔ gap check_ee8a81935659_20 x :=
  missing_iff check_ee8a81935659_20 x
example : tests check_ee8a81935659_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当构建专业化、正规化的应急管理体系，组织有关单位建立专业的应急队伍和专家库，加强应急监测能力建设，提高饮用水水源风险预防和应急管理能力。
并列四项任务
-/
def check_ee8a81935659_24 : Rule := ⟨"市、县（市、区）人民政府", "构建专业化、正规化的应急管理体系", "组织有关单位建立专业的应急队伍和专家库", ["加强应急监测能力建设", "提高饮用水水源风险预防和应急管理能力"]⟩
theorem rule_ee8a81935659_24 (x : Record) :
    review check_ee8a81935659_24 x = .missing ↔ gap check_ee8a81935659_24 x :=
  missing_iff check_ee8a81935659_24 x
example : tests check_ee8a81935659_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第十二条（节选）　峨眉山市人民政府应当协调、处理宗教活动场所与峨眉山保护管理机构以及文物、林业、旅游等方面的关系，维护宗教和睦与社会和谐，维护宗教活动场所、宗教教职人员和信教公民的合法权益。
并列三项任务
-/
def check_6ddf28d3f5e0_12 : Rule := ⟨"峨眉山市人民政府", "协调、处理宗教活动场所与峨眉山保护管理机构以及文物、林业、旅游等方面的关系", "维护宗教和睦与社会和谐", ["维护宗教活动场所、宗教教职人员和信教公民的合法权益"]⟩
theorem rule_6ddf28d3f5e0_12 (x : Record) :
    review check_6ddf28d3f5e0_12 x = .missing ↔ gap check_6ddf28d3f5e0_12 x :=
  missing_iff check_6ddf28d3f5e0_12 x
example : tests check_6ddf28d3f5e0_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
