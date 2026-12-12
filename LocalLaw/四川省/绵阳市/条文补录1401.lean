import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第五十七条（节选）　地方性法规的起草、修改等工作，应当遵守立法技术规范。
标准规范核对
-/
def check_72594047bd5b_57 : Rule := ⟨.technical, "地方性法规的起草、修改等工作，", "遵守", "立法技术规范", []⟩
theorem rule_72594047bd5b_57 (e : Evidence) :
    review check_72594047bd5b_57 e = .unmet ↔ gap check_72594047bd5b_57 e :=
  gap_iff check_72594047bd5b_57 e
example : tests check_72594047bd5b_57 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第三十三条（节选）　规模化畜禽养殖者应当遵守法律、法规有关规定。
规定要求核对
-/
def check_6b618fdf92f3_33 : Rule := ⟨.provisions, "规模化畜禽养殖者", "遵守", "法律、法规有关规定", []⟩
theorem rule_6b618fdf92f3_33 (e : Evidence) :
    review check_6b618fdf92f3_33 e = .unmet ↔ gap check_6b618fdf92f3_33 e :=
  gap_iff check_6b618fdf92f3_33 e
example : tests check_6b618fdf92f3_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第三条（节选）　历史建筑和历史文化街区的保护和管理，应当遵循科学规划、严格保护、规范管理、合理利用的原则，
并列原则核对
-/
def check_08d775fd3901_3 : Rule := ⟨.principles, "历史建筑和历史文化街区的保护和管理，", "遵循", "科学规划", ["严格保护", "规范管理", "合理利用"]⟩
theorem rule_08d775fd3901_3 (e : Evidence) :
    review check_08d775fd3901_3 e = .unmet ↔ gap check_08d775fd3901_3 e :=
  gap_iff check_08d775fd3901_3 e
example : tests check_08d775fd3901_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第九条（节选）　停车设施的建设，应当符合国家、省、市设置标准和设计规范，
标准规范核对
-/
def check_cf3157517ad5_9 : Rule := ⟨.technical, "停车设施的建设，", "符合", "国家、省、市设置标准和设计规范", []⟩
theorem rule_cf3157517ad5_9 (e : Evidence) :
    review check_cf3157517ad5_9 e = .unmet ↔ gap check_cf3157517ad5_9 e :=
  gap_iff check_cf3157517ad5_9 e
example : tests check_cf3157517ad5_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第三十四条（节选）　城市照明应当符合城市容貌标准、城市照明专项规划和相关技术规范要求。
规定要求核对
-/
def check_76429ab315e3_34 : Rule := ⟨.provisions, "城市照明", "符合", "城市容貌标准、城市照明专项规划和相关技术规范要求", []⟩
theorem rule_76429ab315e3_34 (e : Evidence) :
    review check_76429ab315e3_34 e = .unmet ↔ gap check_76429ab315e3_34 e :=
  gap_iff check_76429ab315e3_34 e
example : tests check_76429ab315e3_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第四十一条（节选）　公共场所环境卫生应当符合国家、省环境卫生质量标准。
标准规范核对
-/
def check_76429ab315e3_41 : Rule := ⟨.technical, "公共场所环境卫生", "符合", "国家、省环境卫生质量标准", []⟩
theorem rule_76429ab315e3_41 (e : Evidence) :
    review check_76429ab315e3_41 e = .unmet ↔ gap check_76429ab315e3_41 e :=
  gap_iff check_76429ab315e3_41 e
example : tests check_76429ab315e3_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第十三条（节选）　水生态环境保护规划应当符合国土空间规划，
规划方案核对
-/
def check_958467b713fd_13 : Rule := ⟨.planning, "水生态环境保护规划", "符合", "国土空间规划", []⟩
theorem rule_958467b713fd_13 (e : Evidence) :
    review check_958467b713fd_13 e = .unmet ↔ gap check_958467b713fd_13 e :=
  gap_iff check_958467b713fd_13 e
example : tests check_958467b713fd_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第二十二条（节选）　水电站运营单位、水库管理单位和引水工程管理单位等应当执行水资源调度方案。
规划方案核对
-/
def check_958467b713fd_22 : Rule := ⟨.planning, "水电站运营单位、水库管理单位和引水工程管理单位等", "执行", "水资源调度方案", []⟩
theorem rule_958467b713fd_22 (e : Evidence) :
    review check_958467b713fd_22 e = .unmet ↔ gap check_958467b713fd_22 e :=
  gap_iff check_958467b713fd_22 e
example : tests check_958467b713fd_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第三十三条（节选）　在物业服务区域内停放车辆应当遵守有关停车管理法律、法规规定和小区停车管理制度，
规定要求核对
-/
def check_f64256987074_33 : Rule := ⟨.provisions, "在物业服务区域内停放车辆", "遵守", "有关停车管理法律、法规规定和小区停车管理制度", []⟩
theorem rule_f64256987074_33 (e : Evidence) :
    review check_f64256987074_33 e = .unmet ↔ gap check_f64256987074_33 e :=
  gap_iff check_f64256987074_33 e
example : tests check_f64256987074_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第三十四条（节选）　业主在自有停车位安装充电设施，应当符合有关技术标准和技术规范，
标准规范核对
-/
def check_f64256987074_34 : Rule := ⟨.technical, "业主在自有停车位安装充电设施，", "符合", "有关技术标准和技术规范", []⟩
theorem rule_f64256987074_34 (e : Evidence) :
    review check_f64256987074_34 e = .unmet ↔ gap check_f64256987074_34 e :=
  gap_iff check_f64256987074_34 e
example : tests check_f64256987074_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第九条（节选）　新建住宅小区、旧城连片改造居住区配套的社区综合服务设施，应当符合相关规划要求和国家、省有关标准，
标准规范核对
-/
def check_e431ec3760cc_9 : Rule := ⟨.technical, "新建住宅小区、旧城连片改造居住区配套的社区综合服务设施，", "符合", "相关规划要求和国家、省有关标准", []⟩
theorem rule_e431ec3760cc_9 (e : Evidence) :
    review check_e431ec3760cc_9 e = .unmet ↔ gap check_e431ec3760cc_9 e :=
  gap_iff check_e431ec3760cc_9 e
example : tests check_e431ec3760cc_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
