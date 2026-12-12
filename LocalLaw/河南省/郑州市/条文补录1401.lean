import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第二十五条（节选）　中医食疗养生配方及产品等应当符合食品安全有关法律、法规要求。
规定要求核对
-/
def check_43a6e3d02a74_25 : Rule := ⟨.provisions, "中医食疗养生配方及产品等", "符合", "食品安全有关法律、法规要求", []⟩
theorem rule_43a6e3d02a74_25 (e : Evidence) :
    review check_43a6e3d02a74_25 e = .unmet ↔ gap check_43a6e3d02a74_25 e :=
  gap_iff check_43a6e3d02a74_25 e
example : tests check_43a6e3d02a74_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第十一条（节选）　学校校舍及其他教育教学设施、生活设施的场地和用房，应当符合建设工程质量安全标准。
标准规范核对
-/
def check_5aca8cfa0025_11 : Rule := ⟨.technical, "学校校舍及其他教育教学设施、生活设施的场地和用房，", "符合", "建设工程质量安全标准", []⟩
theorem rule_5aca8cfa0025_11 (e : Evidence) :
    review check_5aca8cfa0025_11 e = .unmet ↔ gap check_5aca8cfa0025_11 e :=
  gap_iff check_5aca8cfa0025_11 e
example : tests check_5aca8cfa0025_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第四条（节选）　会展业发展应当遵循市场运作、政府引导、公平竞争、行业自律的原则，
并列原则核对
-/
def check_a8758115b564_4 : Rule := ⟨.principles, "会展业发展", "遵循", "市场运作", ["政府引导", "公平竞争", "行业自律"]⟩
theorem rule_a8758115b564_4 (e : Evidence) :
    review check_a8758115b564_4 e = .unmet ↔ gap check_a8758115b564_4 e :=
  gap_iff check_a8758115b564_4 e
example : tests check_a8758115b564_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第三条（节选）　从事住房租赁活动，应当遵守法律、法规的规定，
规定要求核对
-/
def check_607d4feb01b4_3 : Rule := ⟨.provisions, "从事住房租赁活动，", "遵守", "法律、法规的规定", []⟩
theorem rule_607d4feb01b4_3 (e : Evidence) :
    review check_607d4feb01b4_3 e = .unmet ↔ gap check_607d4feb01b4_3 e :=
  gap_iff check_607d4feb01b4_3 e
example : tests check_607d4feb01b4_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第十三条（节选）　公共停车场、专用停车场的设置应当符合国家、省规定的技术规范和标准。
标准规范核对
-/
def check_35b11c7e1a24_13 : Rule := ⟨.technical, "公共停车场、专用停车场的设置", "符合", "国家、省规定的技术规范和标准", []⟩
theorem rule_35b11c7e1a24_13 (e : Evidence) :
    review check_35b11c7e1a24_13 e = .unmet ↔ gap check_35b11c7e1a24_13 e :=
  gap_iff check_35b11c7e1a24_13 e
example : tests check_35b11c7e1a24_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第十七条（节选）　安装机械式立体停车设施应当符合特种设备有关要求和技术标准，
标准规范核对
-/
def check_35b11c7e1a24_17 : Rule := ⟨.technical, "安装机械式立体停车设施", "符合", "特种设备有关要求和技术标准", []⟩
theorem rule_35b11c7e1a24_17 (e : Evidence) :
    review check_35b11c7e1a24_17 e = .unmet ↔ gap check_35b11c7e1a24_17 e :=
  gap_iff check_35b11c7e1a24_17 e
example : tests check_35b11c7e1a24_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第十三条（节选）　公路平交道口设计、修建必须符合国家规定的公路工程技术标准的规定。
规定要求核对
-/
def check_af0f8ff53a8a_13 : Rule := ⟨.provisions, "公路平交道口设计、修建", "符合", "国家规定的公路工程技术标准的规定", []⟩
theorem rule_af0f8ff53a8a_13 (e : Evidence) :
    review check_af0f8ff53a8a_13 e = .unmet ↔ gap check_af0f8ff53a8a_13 e :=
  gap_iff check_af0f8ff53a8a_13 e
example : tests check_af0f8ff53a8a_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文节选
第五条（节选）　医疗卫生设施的规划和建设应当遵循统筹安排、合理布局、配套建设、方便群众的原则。
并列原则核对
-/
def check_2313719bf8cc_5 : Rule := ⟨.principles, "医疗卫生设施的规划和建设", "遵循", "统筹安排", ["合理布局", "配套建设", "方便群众"]⟩
theorem rule_2313719bf8cc_5 (e : Evidence) :
    review check_2313719bf8cc_5 e = .unmet ↔ gap check_2313719bf8cc_5 e :=
  gap_iff check_2313719bf8cc_5 e
example : tests check_2313719bf8cc_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文节选
第十九条（节选）　医疗卫生设施的建设，应当符合国家规定的设计规范和建设标准。
标准规范核对
-/
def check_2313719bf8cc_19 : Rule := ⟨.technical, "医疗卫生设施的建设，", "符合", "国家规定的设计规范和建设标准", []⟩
theorem rule_2313719bf8cc_19 (e : Evidence) :
    review check_2313719bf8cc_19 e = .unmet ↔ gap check_2313719bf8cc_19 e :=
  gap_iff check_2313719bf8cc_19 e
example : tests check_2313719bf8cc_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第二十三条（节选）　编制城市设计应当符合经依法批准的城市总体规划和控制性详细规划，
规划方案核对
-/
def check_61601bbe5521_23 : Rule := ⟨.planning, "编制城市设计", "符合", "经依法批准的城市总体规划和控制性详细规划", []⟩
theorem rule_61601bbe5521_23 (e : Evidence) :
    review check_61601bbe5521_23 e = .unmet ↔ gap check_61601bbe5521_23 e :=
  gap_iff check_61601bbe5521_23 e
example : tests check_61601bbe5521_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第五条（节选）　中小学校、幼儿园规划建设应当坚持统一规划、合理布局、方便就学、配套建设的原则。
并列原则核对
-/
def check_8967444abba4_5 : Rule := ⟨.principles, "中小学校、幼儿园规划建设", "坚持", "统一规划", ["合理布局", "方便就学", "配套建设"]⟩
theorem rule_8967444abba4_5 (e : Evidence) :
    review check_8967444abba4_5 e = .unmet ↔ gap check_8967444abba4_5 e :=
  gap_iff check_8967444abba4_5 e
example : tests check_8967444abba4_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第十一条（节选）　中小学校、幼儿园用地周边地区的规划建设，应当符合国家有关规定，
规定要求核对
-/
def check_8967444abba4_11 : Rule := ⟨.provisions, "中小学校、幼儿园用地周边地区的规划建设，", "符合", "国家有关规定", []⟩
theorem rule_8967444abba4_11 (e : Evidence) :
    review check_8967444abba4_11 e = .unmet ↔ gap check_8967444abba4_11 e :=
  gap_iff check_8967444abba4_11 e
example : tests check_8967444abba4_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第十五条（节选）　城市新区开发、旧城区成片改造或城市零星开发时，中小学校、幼儿园建设应当符合中小学校、幼儿园布局专项规划，
规划方案核对
-/
def check_8967444abba4_15 : Rule := ⟨.planning, "城市新区开发、旧城区成片改造或城市零星开发时，中小学校、幼儿园建设", "符合", "中小学校、幼儿园布局专项规划", []⟩
theorem rule_8967444abba4_15 (e : Evidence) :
    review check_8967444abba4_15 e = .unmet ↔ gap check_8967444abba4_15 e :=
  gap_iff check_8967444abba4_15 e
example : tests check_8967444abba4_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第四条（节选）　城市供水应当遵循统一规划、科学管理、保障供应、确保安全的原则。
并列原则核对
-/
def check_9ce0e58db64b_4 : Rule := ⟨.principles, "城市供水", "遵循", "统一规划", ["科学管理", "保障供应", "确保安全"]⟩
theorem rule_9ce0e58db64b_4 (e : Evidence) :
    review check_9ce0e58db64b_4 e = .unmet ↔ gap check_9ce0e58db64b_4 e :=
  gap_iff check_9ce0e58db64b_4 e
example : tests check_9ce0e58db64b_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第七条（节选）　城市公共汽车客运发展应当符合国土空间规划，
规划方案核对
-/
def check_30f08d120002_7 : Rule := ⟨.planning, "城市公共汽车客运发展", "符合", "国土空间规划", []⟩
theorem rule_30f08d120002_7 (e : Evidence) :
    review check_30f08d120002_7 e = .unmet ↔ gap check_30f08d120002_7 e :=
  gap_iff check_30f08d120002_7 e
example : tests check_30f08d120002_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第三十四条（节选）　固体废物处置应当遵循减量化、资源化、无害化的原则。
并列原则核对
-/
def check_6c397e3ba8c3_34 : Rule := ⟨.principles, "固体废物处置", "遵循", "减量化", ["资源化", "无害化"]⟩
theorem rule_6c397e3ba8c3_34 (e : Evidence) :
    review check_6c397e3ba8c3_34 e = .unmet ↔ gap check_6c397e3ba8c3_34 e :=
  gap_iff check_6c397e3ba8c3_34 e
example : tests check_6c397e3ba8c3_34 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第四十三条（节选）　建设、设置环境卫生设施，应当符合城市规划和设置标准。
标准规范核对
-/
def check_6c397e3ba8c3_43 : Rule := ⟨.technical, "建设、设置环境卫生设施，", "符合", "城市规划和设置标准", []⟩
theorem rule_6c397e3ba8c3_43 (e : Evidence) :
    review check_6c397e3ba8c3_43 e = .unmet ↔ gap check_6c397e3ba8c3_43 e :=
  gap_iff check_6c397e3ba8c3_43 e
example : tests check_6c397e3ba8c3_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第三十一条（节选）　管道排水用户排放污水的水质应当符合城市排水管道排放水质标准。
标准规范核对
-/
def check_dacd27a390c5_31 : Rule := ⟨.technical, "管道排水用户排放污水的水质", "符合", "城市排水管道排放水质标准", []⟩
theorem rule_dacd27a390c5_31 (e : Evidence) :
    review check_dacd27a390c5_31 e = .unmet ↔ gap check_dacd27a390c5_31 e :=
  gap_iff check_dacd27a390c5_31 e
example : tests check_dacd27a390c5_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第七条（节选）　建设、勘察、设计、施工、监理、监测、检测、安装拆卸以及其他与建设工程施工活动有关的单位，应当遵守安全生产相关规定，
规定要求核对
-/
def check_679eae8673c3_7 : Rule := ⟨.provisions, "建设、勘察、设计、施工、监理、监测、检测、安装拆卸以及其他与建设工程施工活动有关的单位，", "遵守", "安全生产相关规定", []⟩
theorem rule_679eae8673c3_7 (e : Evidence) :
    review check_679eae8673c3_7 e = .unmet ↔ gap check_679eae8673c3_7 e :=
  gap_iff check_679eae8673c3_7 e
example : tests check_679eae8673c3_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第四条（节选）　户外广告和招牌设置应当遵循统筹规划、安全规范、节能环保、文明美观的原则。
并列原则核对
-/
def check_f317c6cba3f7_4 : Rule := ⟨.principles, "户外广告和招牌设置", "遵循", "统筹规划", ["安全规范", "节能环保", "文明美观"]⟩
theorem rule_f317c6cba3f7_4 (e : Evidence) :
    review check_f317c6cba3f7_4 e = .unmet ↔ gap check_f317c6cba3f7_4 e :=
  gap_iff check_f317c6cba3f7_4 e
example : tests check_f317c6cba3f7_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第七条（节选）　公益广告应当符合法律法规和社会主义道德规范，
规定要求核对
-/
def check_f317c6cba3f7_7 : Rule := ⟨.provisions, "公益广告", "符合", "法律法规和社会主义道德规范", []⟩
theorem rule_f317c6cba3f7_7 (e : Evidence) :
    review check_f317c6cba3f7_7 e = .unmet ↔ gap check_f317c6cba3f7_7 e :=
  gap_iff check_f317c6cba3f7_7 e
example : tests check_f317c6cba3f7_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第二十二条（节选）　房屋安全鉴定单位的鉴定结论是认定房屋安全状况的依据，鉴定程序、方法和鉴定报告应当符合国家、行业、地方相关标准和规范。
规定要求核对
-/
def check_46296775661d_22 : Rule := ⟨.provisions, "房屋安全鉴定单位的鉴定结论是认定房屋安全状况的依据，鉴定程序、方法和鉴定报告", "符合", "国家、行业、地方相关标准和规范", []⟩
theorem rule_46296775661d_22 (e : Evidence) :
    review check_46296775661d_22 e = .unmet ↔ gap check_46296775661d_22 e :=
  gap_iff check_46296775661d_22 e
example : tests check_46296775661d_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第五条（节选）　机动车维修市场管理应当遵循统一规划、合理布局、规范经营、依法管理的原则，
并列原则核对
-/
def check_cb80a7714523_5 : Rule := ⟨.principles, "机动车维修市场管理", "遵循", "统一规划", ["合理布局", "规范经营", "依法管理"]⟩
theorem rule_cb80a7714523_5 (e : Evidence) :
    review check_cb80a7714523_5 e = .unmet ↔ gap check_cb80a7714523_5 e :=
  gap_iff check_cb80a7714523_5 e
example : tests check_cb80a7714523_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第四条（节选）　湿地保护应当坚持全面保护、统筹规划、科学修复、合理利用、可持续发展的原则，
并列原则核对
-/
def check_2f7b9219ebfa_4 : Rule := ⟨.principles, "湿地保护", "坚持", "全面保护", ["统筹规划", "科学修复", "合理利用", "可持续发展"]⟩
theorem rule_2f7b9219ebfa_4 (e : Evidence) :
    review check_2f7b9219ebfa_4 e = .unmet ↔ gap check_2f7b9219ebfa_4 e :=
  gap_iff check_2f7b9219ebfa_4 e
example : tests check_2f7b9219ebfa_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第二十七条（节选）　在湿地保护范围内从事旅游、餐饮等经营活动应当符合湿地保护规划。
规划方案核对
-/
def check_2f7b9219ebfa_27 : Rule := ⟨.planning, "在湿地保护范围内从事旅游、餐饮等经营活动", "符合", "湿地保护规划", []⟩
theorem rule_2f7b9219ebfa_27 (e : Evidence) :
    review check_2f7b9219ebfa_27 e = .unmet ↔ gap check_2f7b9219ebfa_27 e :=
  gap_iff check_2f7b9219ebfa_27 e
example : tests check_2f7b9219ebfa_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第二十八条（节选）　黄河湿地保护区域内种植业、水产业、旅游业应当符合湿地保护规划。
规划方案核对
-/
def check_2f7b9219ebfa_28 : Rule := ⟨.planning, "黄河湿地保护区域内种植业、水产业、旅游业", "符合", "湿地保护规划", []⟩
theorem rule_2f7b9219ebfa_28 (e : Evidence) :
    review check_2f7b9219ebfa_28 e = .unmet ↔ gap check_2f7b9219ebfa_28 e :=
  gap_iff check_2f7b9219ebfa_28 e
example : tests check_2f7b9219ebfa_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第七条（节选）　新建、改建、扩建燃气工程项目，应当符合燃气发展规划，
规划方案核对
-/
def check_c436ee3d9097_7 : Rule := ⟨.planning, "新建、改建、扩建燃气工程项目，", "符合", "燃气发展规划", []⟩
theorem rule_c436ee3d9097_7 (e : Evidence) :
    review check_c436ee3d9097_7 e = .unmet ↔ gap check_c436ee3d9097_7 e :=
  gap_iff check_c436ee3d9097_7 e
example : tests check_c436ee3d9097_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第四十一条（节选）　燃气企业选用的燃气贮罐、燃气钢瓶和调压器具应当符合规定的标准，
标准规范核对
-/
def check_c436ee3d9097_41 : Rule := ⟨.technical, "燃气企业选用的燃气贮罐、燃气钢瓶和调压器具", "符合", "规定的标准", []⟩
theorem rule_c436ee3d9097_41 (e : Evidence) :
    review check_c436ee3d9097_41 e = .unmet ↔ gap check_c436ee3d9097_41 e :=
  gap_iff check_c436ee3d9097_41 e
example : tests check_c436ee3d9097_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第五十三条（节选）　既有住宅加装电梯应当坚持业主自愿、社区引导、充分协商、保障安全、依法监管的原则。
并列原则核对
-/
def check_b41c2e8766ba_53 : Rule := ⟨.principles, "既有住宅加装电梯", "坚持", "业主自愿", ["社区引导", "充分协商", "保障安全", "依法监管"]⟩
theorem rule_b41c2e8766ba_53 (e : Evidence) :
    review check_b41c2e8766ba_53 e = .unmet ↔ gap check_b41c2e8766ba_53 e :=
  gap_iff check_b41c2e8766ba_53 e
example : tests check_b41c2e8766ba_53 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第十一条（节选）　设置急救医疗中心（站）应当符合医疗机构设置规划和建设标准，
标准规范核对
-/
def check_1fed1a9eb02e_11 : Rule := ⟨.technical, "设置急救医疗中心（站）", "符合", "医疗机构设置规划和建设标准", []⟩
theorem rule_1fed1a9eb02e_11 (e : Evidence) :
    review check_1fed1a9eb02e_11 e = .unmet ↔ gap check_1fed1a9eb02e_11 e :=
  gap_iff check_1fed1a9eb02e_11 e
example : tests check_1fed1a9eb02e_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第二十九条（节选）　急救医疗车辆的配备应当符合国家标准，
标准规范核对
-/
def check_1fed1a9eb02e_29 : Rule := ⟨.technical, "急救医疗车辆的配备", "符合", "国家标准", []⟩
theorem rule_1fed1a9eb02e_29 (e : Evidence) :
    review check_1fed1a9eb02e_29 e = .unmet ↔ gap check_1fed1a9eb02e_29 e :=
  gap_iff check_1fed1a9eb02e_29 e
example : tests check_1fed1a9eb02e_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第三条（节选）　贾鲁河保护应当坚持统筹规划、绿色发展、系统治理、协同推进的原则。
并列原则核对
-/
def check_630ed554cab9_3 : Rule := ⟨.principles, "贾鲁河保护", "坚持", "统筹规划", ["绿色发展", "系统治理", "协同推进"]⟩
theorem rule_630ed554cab9_3 (e : Evidence) :
    review check_630ed554cab9_3 e = .unmet ↔ gap check_630ed554cab9_3 e :=
  gap_iff check_630ed554cab9_3 e
example : tests check_630ed554cab9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第十三条（节选）　在郑韩故城遗址建设控制地带内进行工程建设的，其高度、体量、外观、色调应当符合郑韩故城遗址保护规划有关规定，
规定要求核对
-/
def check_bfe2488d6c84_13 : Rule := ⟨.provisions, "在郑韩故城遗址建设控制地带内进行工程建设的，其高度、体量、外观、色调", "符合", "郑韩故城遗址保护规划有关规定", []⟩
theorem rule_bfe2488d6c84_13 (e : Evidence) :
    review check_bfe2488d6c84_13 e = .unmet ↔ gap check_bfe2488d6c84_13 e :=
  gap_iff check_bfe2488d6c84_13 e
example : tests check_bfe2488d6c84_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第八条（节选）　居（村）民应当遵守网格化服务管理规定，
规定要求核对
-/
def check_a143e5bd4fff_8 : Rule := ⟨.provisions, "居（村）民", "遵守", "网格化服务管理规定", []⟩
theorem rule_a143e5bd4fff_8 (e : Evidence) :
    review check_a143e5bd4fff_8 e = .unmet ↔ gap check_a143e5bd4fff_8 e :=
  gap_iff check_a143e5bd4fff_8 e
example : tests check_a143e5bd4fff_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第十一条（节选）　网格划分工作，应当遵循规模适度、界限清晰、无缝覆盖、便于服务管理的原则。
并列原则核对
-/
def check_a143e5bd4fff_11 : Rule := ⟨.principles, "网格划分工作，", "遵循", "规模适度", ["界限清晰", "无缝覆盖", "便于服务管理"]⟩
theorem rule_a143e5bd4fff_11 (e : Evidence) :
    review check_a143e5bd4fff_11 e = .unmet ↔ gap check_a143e5bd4fff_11 e :=
  gap_iff check_a143e5bd4fff_11 e
example : tests check_a143e5bd4fff_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
