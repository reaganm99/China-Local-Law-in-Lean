import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第八条（节选）　第三方机构应当遵循独立、客观、公正的原则，
并列原则核对
-/
def check_80715d826da0_8 : Rule := ⟨.principles, "第三方机构", "遵循", "独立", ["客观", "公正"]⟩
theorem rule_80715d826da0_8 (e : Evidence) :
    review check_80715d826da0_8 e = .unmet ↔ gap check_80715d826da0_8 e :=
  gap_iff check_80715d826da0_8 e
example : tests check_80715d826da0_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第三条（节选）　停车场规划、建设、使用和管理应当坚持统筹规划、配套建设、有效利用、社会共治的原则。
并列原则核对
-/
def check_afc6089e8fc8_3 : Rule := ⟨.principles, "停车场规划、建设、使用和管理", "坚持", "统筹规划", ["配套建设", "有效利用", "社会共治"]⟩
theorem rule_afc6089e8fc8_3 (e : Evidence) :
    review check_afc6089e8fc8_3 e = .unmet ↔ gap check_afc6089e8fc8_3 e :=
  gap_iff check_afc6089e8fc8_3 e
example : tests check_afc6089e8fc8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第九条（节选）　公共体育设施的设计、施工、安装以及相关器材，应当符合国家有关技术标准。
标准规范核对
-/
def check_92fbde378dae_9 : Rule := ⟨.technical, "公共体育设施的设计、施工、安装以及相关器材，", "符合", "国家有关技术标准", []⟩
theorem rule_92fbde378dae_9 (e : Evidence) :
    review check_92fbde378dae_9 e = .unmet ↔ gap check_92fbde378dae_9 e :=
  gap_iff check_92fbde378dae_9 e
example : tests check_92fbde378dae_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第三条（节选）　出租汽车客运经营应当遵循统一管理、依法经营、公平竞争、安全运营、规范服务的原则。
并列原则核对
-/
def check_c6581baf50d3_3 : Rule := ⟨.principles, "出租汽车客运经营", "遵循", "统一管理", ["依法经营", "公平竞争", "安全运营", "规范服务"]⟩
theorem rule_c6581baf50d3_3 (e : Evidence) :
    review check_c6581baf50d3_3 e = .unmet ↔ gap check_c6581baf50d3_3 e :=
  gap_iff check_c6581baf50d3_3 e
example : tests check_c6581baf50d3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第三条（节选）　历史文化名城保护应当遵循科学规划、保护优先、分类管理、合理利用、共保共享的原则，
并列原则核对
-/
def check_ce53811ab09c_3 : Rule := ⟨.principles, "历史文化名城保护", "遵循", "科学规划", ["保护优先", "分类管理", "合理利用", "共保共享"]⟩
theorem rule_ce53811ab09c_3 (e : Evidence) :
    review check_ce53811ab09c_3 e = .unmet ↔ gap check_ce53811ab09c_3 e :=
  gap_iff check_ce53811ab09c_3 e
example : tests check_ce53811ab09c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第十一条（节选）　保护对象的认定应当符合国家和省有关规定；
规定要求核对
-/
def check_ce53811ab09c_11 : Rule := ⟨.provisions, "保护对象的认定", "符合", "国家和省有关规定", []⟩
theorem rule_ce53811ab09c_11 (e : Evidence) :
    review check_ce53811ab09c_11 e = .unmet ↔ gap check_ce53811ab09c_11 e :=
  gap_iff check_ce53811ab09c_11 e
example : tests check_ce53811ab09c_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第四十二条（节选）　保护范围内新建建筑物、构筑物应当符合保护建设规划要求，
规划方案核对
-/
def check_ce53811ab09c_42 : Rule := ⟨.planning, "保护范围内新建建筑物、构筑物", "符合", "保护建设规划要求", []⟩
theorem rule_ce53811ab09c_42 (e : Evidence) :
    review check_ce53811ab09c_42 e = .unmet ↔ gap check_ce53811ab09c_42 e :=
  gap_iff check_ce53811ab09c_42 e
example : tests check_ce53811ab09c_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第八条（节选）　制定、修改和实施城乡规划应当遵守国家、省有关标准、规范和市有关规定，
规定要求核对
-/
def check_759c76a728db_8 : Rule := ⟨.provisions, "制定、修改和实施城乡规划", "遵守", "国家、省有关标准、规范和市有关规定", []⟩
theorem rule_759c76a728db_8 (e : Evidence) :
    review check_759c76a728db_8 e = .unmet ↔ gap check_759c76a728db_8 e :=
  gap_iff check_759c76a728db_8 e
example : tests check_759c76a728db_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第十四条（节选）　修建性详细规划应当符合控制性详细规划，
规划方案核对
-/
def check_759c76a728db_14 : Rule := ⟨.planning, "修建性详细规划", "符合", "控制性详细规划", []⟩
theorem rule_759c76a728db_14 (e : Evidence) :
    review check_759c76a728db_14 e = .unmet ↔ gap check_759c76a728db_14 e :=
  gap_iff check_759c76a728db_14 e
example : tests check_759c76a728db_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第十八条（节选）　开发利用城市地下空间，应当符合国土空间规划要求，
规划方案核对
-/
def check_54790fd5b64a_18 : Rule := ⟨.planning, "开发利用城市地下空间，", "符合", "国土空间规划要求", []⟩
theorem rule_54790fd5b64a_18 (e : Evidence) :
    review check_54790fd5b64a_18 e = .unmet ↔ gap check_54790fd5b64a_18 e :=
  gap_iff check_54790fd5b64a_18 e
example : tests check_54790fd5b64a_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第三十一条（节选）　地下空间建设项目的勘察设计，应当符合相关技术规范和安全标准，
标准规范核对
-/
def check_54790fd5b64a_31 : Rule := ⟨.technical, "地下空间建设项目的勘察设计，", "符合", "相关技术规范和安全标准", []⟩
theorem rule_54790fd5b64a_31 (e : Evidence) :
    review check_54790fd5b64a_31 e = .unmet ↔ gap check_54790fd5b64a_31 e :=
  gap_iff check_54790fd5b64a_31 e
example : tests check_54790fd5b64a_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第三十四条（节选）　地下空间建设项目的外围边线与用地界线等退让距离，应当符合法律、法规、相关规划和技术标准的要求。
规定要求核对
-/
def check_54790fd5b64a_34 : Rule := ⟨.provisions, "地下空间建设项目的外围边线与用地界线等退让距离，", "符合", "法律、法规、相关规划和技术标准的要求", []⟩
theorem rule_54790fd5b64a_34 (e : Evidence) :
    review check_54790fd5b64a_34 e = .unmet ↔ gap check_54790fd5b64a_34 e :=
  gap_iff check_54790fd5b64a_34 e
example : tests check_54790fd5b64a_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第七条（节选）　城市建筑外立面设计建设、装饰装修应当符合市城市建筑外立面容貌标准。
标准规范核对
-/
def check_c7341430f932_7 : Rule := ⟨.technical, "城市建筑外立面设计建设、装饰装修", "符合", "市城市建筑外立面容貌标准", []⟩
theorem rule_c7341430f932_7 (e : Evidence) :
    review check_c7341430f932_7 e = .unmet ↔ gap check_c7341430f932_7 e :=
  gap_iff check_c7341430f932_7 e
example : tests check_c7341430f932_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第十五条（节选）　城市建筑外立面景观照明设施应当符合城市照明专项规划和市城市建筑外立面容貌标准。
标准规范核对
-/
def check_c7341430f932_15 : Rule := ⟨.technical, "城市建筑外立面景观照明设施", "符合", "城市照明专项规划和市城市建筑外立面容貌标准", []⟩
theorem rule_c7341430f932_15 (e : Evidence) :
    review check_c7341430f932_15 e = .unmet ↔ gap check_c7341430f932_15 e :=
  gap_iff check_c7341430f932_15 e
example : tests check_c7341430f932_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第十八条（节选）　附着于城市建筑外立面的外排油烟口、污水道口、炉口等排污口的设置应当符合市城市建筑外立面容貌标准。
标准规范核对
-/
def check_c7341430f932_18 : Rule := ⟨.technical, "附着于城市建筑外立面的外排油烟口、污水道口、炉口等排污口的设置", "符合", "市城市建筑外立面容貌标准", []⟩
theorem rule_c7341430f932_18 (e : Evidence) :
    review check_c7341430f932_18 e = .unmet ↔ gap check_c7341430f932_18 e :=
  gap_iff check_c7341430f932_18 e
example : tests check_c7341430f932_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第四条（节选）　城市绿化应当遵循因地制宜、生态优先、科学规划、严格保护的原则。
并列原则核对
-/
def check_8d4a2f4ec2d1_4 : Rule := ⟨.principles, "城市绿化", "遵循", "因地制宜", ["生态优先", "科学规划", "严格保护"]⟩
theorem rule_8d4a2f4ec2d1_4 (e : Evidence) :
    review check_8d4a2f4ec2d1_4 e = .unmet ↔ gap check_8d4a2f4ec2d1_4 e :=
  gap_iff check_8d4a2f4ec2d1_4 e
example : tests check_8d4a2f4ec2d1_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第十条（节选）　中小学（幼儿园）的选址应当符合学校设置标准，
标准规范核对
-/
def check_66676db82969_10 : Rule := ⟨.technical, "中小学（幼儿园）的选址", "符合", "学校设置标准", []⟩
theorem rule_66676db82969_10 (e : Evidence) :
    review check_66676db82969_10 e = .unmet ↔ gap check_66676db82969_10 e :=
  gap_iff check_66676db82969_10 e
example : tests check_66676db82969_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第四条（节选）　生产经营单位是安全生产的责任主体，应当遵守安全生产法律、法规和标准，
标准规范核对
-/
def check_5de143724a26_4 : Rule := ⟨.technical, "生产经营单位是安全生产的责任主体，", "遵守", "安全生产法律、法规和标准", []⟩
theorem rule_5de143724a26_4 (e : Evidence) :
    review check_5de143724a26_4 e = .unmet ↔ gap check_5de143724a26_4 e :=
  gap_iff check_5de143724a26_4 e
example : tests check_5de143724a26_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第二十八条（节选）　设置户外广告设施，应当符合户外广告设置规划、户外广告设置技术规范和标准。
标准规范核对
-/
def check_8f2932b79cb1_28 : Rule := ⟨.technical, "设置户外广告设施，", "符合", "户外广告设置规划、户外广告设置技术规范和标准", []⟩
theorem rule_8f2932b79cb1_28 (e : Evidence) :
    review check_8f2932b79cb1_28 e = .unmet ↔ gap check_8f2932b79cb1_28 e :=
  gap_iff check_8f2932b79cb1_28 e
example : tests check_8f2932b79cb1_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第二十七条（节选）　在建筑装饰装修活动中，使用电梯搬运装修材料应当遵守电梯安全运行的管理规定。
规定要求核对
-/
def check_b363c780c26b_27 : Rule := ⟨.provisions, "在建筑装饰装修活动中，使用电梯搬运装修材料", "遵守", "电梯安全运行的管理规定", []⟩
theorem rule_b363c780c26b_27 (e : Evidence) :
    review check_b363c780c26b_27 e = .unmet ↔ gap check_b363c780c26b_27 e :=
  gap_iff check_b363c780c26b_27 e
example : tests check_b363c780c26b_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第三条（节选）　快递业务经营和快递业发展应当遵循市场主导、创新驱动、绿色节能、保障安全的原则，
并列原则核对
-/
def check_6d93102ff9e3_3 : Rule := ⟨.principles, "快递业务经营和快递业发展", "遵循", "市场主导", ["创新驱动", "绿色节能", "保障安全"]⟩
theorem rule_6d93102ff9e3_3 (e : Evidence) :
    review check_6d93102ff9e3_3 e = .unmet ↔ gap check_6d93102ff9e3_3 e :=
  gap_iff check_6d93102ff9e3_3 e
example : tests check_6d93102ff9e3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第四条（节选）　排水与污水处理应当遵循科学规划、配套建设、雨污分流、保障安全、综合利用、统筹城乡的原则。
并列原则核对
-/
def check_a5a38bfea25f_4 : Rule := ⟨.principles, "排水与污水处理", "遵循", "科学规划", ["配套建设", "雨污分流", "保障安全", "综合利用", "统筹城乡"]⟩
theorem rule_a5a38bfea25f_4 (e : Evidence) :
    review check_a5a38bfea25f_4 e = .unmet ↔ gap check_a5a38bfea25f_4 e :=
  gap_iff check_a5a38bfea25f_4 e
example : tests check_a5a38bfea25f_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第十三条（节选）　排水设施建设所用材料应当符合国家有关标准和设计要求，
规定要求核对
-/
def check_a5a38bfea25f_13 : Rule := ⟨.provisions, "排水设施建设所用材料", "符合", "国家有关标准和设计要求", []⟩
theorem rule_a5a38bfea25f_13 (e : Evidence) :
    review check_a5a38bfea25f_13 e = .unmet ↔ gap check_a5a38bfea25f_13 e :=
  gap_iff check_a5a38bfea25f_13 e
example : tests check_a5a38bfea25f_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第十九条（节选）　排水户排入排水管网的水质，应当符合污水排入城镇下水道水质标准。
标准规范核对
-/
def check_a5a38bfea25f_19 : Rule := ⟨.technical, "排水户排入排水管网的水质，", "符合", "污水排入城镇下水道水质标准", []⟩
theorem rule_a5a38bfea25f_19 (e : Evidence) :
    review check_a5a38bfea25f_19 e = .unmet ↔ gap check_a5a38bfea25f_19 e :=
  gap_iff check_a5a38bfea25f_19 e
example : tests check_a5a38bfea25f_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第三条（节选）　数据工作应当遵循统筹规划、创新发展、共享开放、深化应用、保障安全的原则。
并列原则核对
-/
def check_bbd1aecc70a7_3 : Rule := ⟨.principles, "数据工作", "遵循", "统筹规划", ["创新发展", "共享开放", "深化应用", "保障安全"]⟩
theorem rule_bbd1aecc70a7_3 (e : Evidence) :
    review check_bbd1aecc70a7_3 e = .unmet ↔ gap check_bbd1aecc70a7_3 e :=
  gap_iff check_bbd1aecc70a7_3 e
example : tests check_bbd1aecc70a7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第二十五条（节选）　分配公共数据资源授权运营产生的经济收益，应当遵循依法依规、公平公正、公益优先、合理收益的原则，
并列原则核对
-/
def check_bbd1aecc70a7_25 : Rule := ⟨.principles, "分配公共数据资源授权运营产生的经济收益，", "遵循", "依法依规", ["公平公正", "公益优先", "合理收益"]⟩
theorem rule_bbd1aecc70a7_25 (e : Evidence) :
    review check_bbd1aecc70a7_25 e = .unmet ↔ gap check_bbd1aecc70a7_25 e :=
  gap_iff check_bbd1aecc70a7_25 e
example : tests check_bbd1aecc70a7_25 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第十九条（节选）　采供血机构的采供血活动应当符合国家规定的标准和技术规范，
标准规范核对
-/
def check_5990905d99be_19 : Rule := ⟨.technical, "采供血机构的采供血活动", "符合", "国家规定的标准和技术规范", []⟩
theorem rule_5990905d99be_19 (e : Evidence) :
    review check_5990905d99be_19 e = .unmet ↔ gap check_5990905d99be_19 e :=
  gap_iff check_5990905d99be_19 e
example : tests check_5990905d99be_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第三条（节选）　水路交通运输发展应当遵循统筹协调、创新驱动、绿色发展、安全畅通、科学利用、高效便民的原则，
并列原则核对
-/
def check_ce61188afabf_3 : Rule := ⟨.principles, "水路交通运输发展", "遵循", "统筹协调", ["创新驱动", "绿色发展", "安全畅通", "科学利用", "高效便民"]⟩
theorem rule_ce61188afabf_3 (e : Evidence) :
    review check_ce61188afabf_3 e = .unmet ↔ gap check_ce61188afabf_3 e :=
  gap_iff check_ce61188afabf_3 e
example : tests check_ce61188afabf_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第十二条（节选）　建设工程使用夹芯板的，其夹芯材料的燃烧性能应当符合工程建设消防技术标准。
标准规范核对
-/
def check_87418de26d2b_12 : Rule := ⟨.technical, "建设工程使用夹芯板的，其夹芯材料的燃烧性能", "符合", "工程建设消防技术标准", []⟩
theorem rule_87418de26d2b_12 (e : Evidence) :
    review check_87418de26d2b_12 e = .unmet ↔ gap check_87418de26d2b_12 e :=
  gap_iff check_87418de26d2b_12 e
example : tests check_87418de26d2b_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第十三条（节选）　施工现场使用的模板、支模架、脚手架、防护网应当符合工程建设消防技术标准。
标准规范核对
-/
def check_87418de26d2b_13 : Rule := ⟨.technical, "施工现场使用的模板、支模架、脚手架、防护网", "符合", "工程建设消防技术标准", []⟩
theorem rule_87418de26d2b_13 (e : Evidence) :
    review check_87418de26d2b_13 e = .unmet ↔ gap check_87418de26d2b_13 e :=
  gap_iff check_87418de26d2b_13 e
example : tests check_87418de26d2b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第二十四条（节选）　淮海战役不可移动红色物质资源的修缮、修复，应当遵循尊重原貌、最小干预的原则，
并列原则核对
-/
def check_735915ceab09_24 : Rule := ⟨.principles, "淮海战役不可移动红色物质资源的修缮、修复，", "遵循", "尊重原貌", ["最小干预"]⟩
theorem rule_735915ceab09_24 (e : Evidence) :
    review check_735915ceab09_24 e = .unmet ↔ gap check_735915ceab09_24 e :=
  gap_iff check_735915ceab09_24 e
example : tests check_735915ceab09_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第三条（节选）　节约用水应当遵循统一规划、综合利用、总量控制、计划用水、定额管理的原则。
并列原则核对
-/
def check_0ff0dd7d5023_3 : Rule := ⟨.principles, "节约用水", "遵循", "统一规划", ["综合利用", "总量控制", "计划用水", "定额管理"]⟩
theorem rule_0ff0dd7d5023_3 (e : Evidence) :
    review check_0ff0dd7d5023_3 e = .unmet ↔ gap check_0ff0dd7d5023_3 e :=
  gap_iff check_0ff0dd7d5023_3 e
example : tests check_0ff0dd7d5023_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第三条（节选）　质量促进应当坚持标准引领、品牌发展、创新驱动、社会共建的原则，
并列原则核对
-/
def check_aa4c9ac8c224_3 : Rule := ⟨.principles, "质量促进", "坚持", "标准引领", ["品牌发展", "创新驱动", "社会共建"]⟩
theorem rule_aa4c9ac8c224_3 (e : Evidence) :
    review check_aa4c9ac8c224_3 e = .unmet ↔ gap check_aa4c9ac8c224_3 e :=
  gap_iff check_aa4c9ac8c224_3 e
example : tests check_aa4c9ac8c224_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第十一条（节选）　建设工程应当符合强制性标准、技术规程规范以及国家行业相关要求。
规定要求核对
-/
def check_aa4c9ac8c224_11 : Rule := ⟨.provisions, "建设工程", "符合", "强制性标准、技术规程规范以及国家行业相关要求", []⟩
theorem rule_aa4c9ac8c224_11 (e : Evidence) :
    review check_aa4c9ac8c224_11 e = .unmet ↔ gap check_aa4c9ac8c224_11 e :=
  gap_iff check_aa4c9ac8c224_11 e
example : tests check_aa4c9ac8c224_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
原文节选
第十五条（节选）　在观音机场飞行区电磁环境保护区域内，工业、科研、医疗、电气化铁路、高压输电线路等设施产生的无线电波辐射，应当符合国家有关规定和相关标准，
标准规范核对
-/
def check_7d45c635e10f_15 : Rule := ⟨.technical, "在观音机场飞行区电磁环境保护区域内，工业、科研、医疗、电气化铁路、高压输电线路等设施产生的无线电波辐射，", "符合", "国家有关规定和相关标准", []⟩
theorem rule_7d45c635e10f_15 (e : Evidence) :
    review check_7d45c635e10f_15 e = .unmet ↔ gap check_7d45c635e10f_15 e :=
  gap_iff check_7d45c635e10f_15 e
example : tests check_7d45c635e10f_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
