import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第二十六条（节选）　维修资金的使用，应当遵循方便快捷、公开透明、受益人和负担人相一致的原则，
并列原则核对
-/
def check_03e880ae9453_26 : Rule := ⟨.principles, "维修资金的使用，", "遵循", "方便快捷", ["公开透明", "受益人和负担人相一致"]⟩
theorem rule_03e880ae9453_26 (e : Evidence) :
    review check_03e880ae9453_26 e = .unmet ↔ gap check_03e880ae9453_26 e :=
  gap_iff check_03e880ae9453_26 e
example : tests check_03e880ae9453_26 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第十条（节选）　从事再生资源回收活动的企业和个体经营者，选址应当符合再生资源回收体系建设规划，
规划方案核对
-/
def check_e06515dc428c_10 : Rule := ⟨.planning, "从事再生资源回收活动的企业和个体经营者，选址", "符合", "再生资源回收体系建设规划", []⟩
theorem rule_e06515dc428c_10 (e : Evidence) :
    review check_e06515dc428c_10 e = .unmet ↔ gap check_e06515dc428c_10 e :=
  gap_iff check_e06515dc428c_10 e
example : tests check_e06515dc428c_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第十五条（节选）　再生资源回收应当遵守国家价格法律、法规规定，
规定要求核对
-/
def check_e06515dc428c_15 : Rule := ⟨.provisions, "再生资源回收", "遵守", "国家价格法律、法规规定", []⟩
theorem rule_e06515dc428c_15 (e : Evidence) :
    review check_e06515dc428c_15 e = .unmet ↔ gap check_e06515dc428c_15 e :=
  gap_iff check_e06515dc428c_15 e
example : tests check_e06515dc428c_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第二十三条（节选）　再生资源综合利用产品的生产、销售应当符合国家和省有关法律、法规的规定。
规定要求核对
-/
def check_e06515dc428c_23 : Rule := ⟨.provisions, "再生资源综合利用产品的生产、销售", "符合", "国家和省有关法律、法规的规定", []⟩
theorem rule_e06515dc428c_23 (e : Evidence) :
    review check_e06515dc428c_23 e = .unmet ↔ gap check_e06515dc428c_23 e :=
  gap_iff check_e06515dc428c_23 e
example : tests check_e06515dc428c_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_50564963874a_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_50564963874a_3 (e : Evidence) :
    review check_50564963874a_3 e = .unmet ↔ gap check_50564963874a_3 e :=
  gap_iff check_50564963874a_3 e
example : tests check_50564963874a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第十一条（节选）　控制性详细规划应当符合总体规划和国家、省、市相关技术标准和规范。
规定要求核对
-/
def check_50564963874a_11 : Rule := ⟨.provisions, "控制性详细规划", "符合", "总体规划和国家、省、市相关技术标准和规范", []⟩
theorem rule_50564963874a_11 (e : Evidence) :
    review check_50564963874a_11 e = .unmet ↔ gap check_50564963874a_11 e :=
  gap_iff check_50564963874a_11 e
example : tests check_50564963874a_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第十九条（节选）　编制城乡规划应当遵守国家、省、市有关法律、法规、技术标准和规范，
规定要求核对
-/
def check_50564963874a_19 : Rule := ⟨.provisions, "编制城乡规划", "遵守", "国家、省、市有关法律、法规、技术标准和规范", []⟩
theorem rule_50564963874a_19 (e : Evidence) :
    review check_50564963874a_19 e = .unmet ↔ gap check_50564963874a_19 e :=
  gap_iff check_50564963874a_19 e
example : tests check_50564963874a_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第二十八条（节选）　各项建设用地和建设工程应当符合城乡规划，
规划方案核对
-/
def check_50564963874a_28 : Rule := ⟨.planning, "各项建设用地和建设工程", "符合", "城乡规划", []⟩
theorem rule_50564963874a_28 (e : Evidence) :
    review check_50564963874a_28 e = .unmet ↔ gap check_50564963874a_28 e :=
  gap_iff check_50564963874a_28 e
example : tests check_50564963874a_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第三十一条（节选）　本市行政区域内通信基站的选址与建设，应当符合城乡规划。
规划方案核对
-/
def check_50564963874a_31 : Rule := ⟨.planning, "本市行政区域内通信基站的选址与建设，", "符合", "城乡规划", []⟩
theorem rule_50564963874a_31 (e : Evidence) :
    review check_50564963874a_31 e = .unmet ↔ gap check_50564963874a_31 e :=
  gap_iff check_50564963874a_31 e
example : tests check_50564963874a_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第五条（节选）　热电联产、大型热源等集中供热管网范围内的燃煤锅炉，污染物排放应当符合大气污染物排放标准。
标准规范核对
-/
def check_8f69590cdc44_5 : Rule := ⟨.technical, "热电联产、大型热源等集中供热管网范围内的燃煤锅炉，污染物排放", "符合", "大气污染物排放标准", []⟩
theorem rule_8f69590cdc44_5 (e : Evidence) :
    review check_8f69590cdc44_5 e = .unmet ↔ gap check_8f69590cdc44_5 e :=
  gap_iff check_8f69590cdc44_5 e
example : tests check_8f69590cdc44_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第十一条（节选）　城镇污水处理设施维护运营单位处理污水应当符合国家和地方规定的排放标准，
标准规范核对
-/
def check_e7ff7a4e0033_11 : Rule := ⟨.technical, "城镇污水处理设施维护运营单位处理污水", "符合", "国家和地方规定的排放标准", []⟩
theorem rule_e7ff7a4e0033_11 (e : Evidence) :
    review check_e7ff7a4e0033_11 e = .unmet ↔ gap check_e7ff7a4e0033_11 e :=
  gap_iff check_e7ff7a4e0033_11 e
example : tests check_e7ff7a4e0033_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第四条（节选）　新建、改建、扩建燃气设施建设工程，应当符合国土空间规划和燃气发展规划，
规划方案核对
-/
def check_4cbf957d3e1e_4 : Rule := ⟨.planning, "新建、改建、扩建燃气设施建设工程，", "符合", "国土空间规划和燃气发展规划", []⟩
theorem rule_4cbf957d3e1e_4 (e : Evidence) :
    review check_4cbf957d3e1e_4 e = .unmet ↔ gap check_4cbf957d3e1e_4 e :=
  gap_iff check_4cbf957d3e1e_4 e
example : tests check_4cbf957d3e1e_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第八条（节选）　城市建筑物、构筑物和其他设施应当符合城市容貌标准。
标准规范核对
-/
def check_6677b34f8a8a_8 : Rule := ⟨.technical, "城市建筑物、构筑物和其他设施", "符合", "城市容貌标准", []⟩
theorem rule_6677b34f8a8a_8 (e : Evidence) :
    review check_6677b34f8a8a_8 e = .unmet ↔ gap check_6677b34f8a8a_8 e :=
  gap_iff check_6677b34f8a8a_8 e
example : tests check_6677b34f8a8a_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第六条（节选）　县（市）、区旅游资源开发利用和保护规划，应当符合城市总体规划和全市旅游发展规划，
规划方案核对
-/
def check_ce9593fa4c29_6 : Rule := ⟨.planning, "县（市）、区旅游资源开发利用和保护规划，", "符合", "城市总体规划和全市旅游发展规划", []⟩
theorem rule_ce9593fa4c29_6 (e : Evidence) :
    review check_ce9593fa4c29_6 e = .unmet ↔ gap check_ce9593fa4c29_6 e :=
  gap_iff check_ce9593fa4c29_6 e
example : tests check_ce9593fa4c29_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第七条（节选）　专业规划应当符合综合规划。
规划方案核对
-/
def check_a63113e4cea6_7 : Rule := ⟨.planning, "专业规划", "符合", "综合规划", []⟩
theorem rule_a63113e4cea6_7 (e : Evidence) :
    review check_a63113e4cea6_7 e = .unmet ↔ gap check_a63113e4cea6_7 e :=
  gap_iff check_a63113e4cea6_7 e
example : tests check_a63113e4cea6_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文节选
第四条（节选）　违法建设治理应当遵循统一领导、属地负责、源头防控、分类查处、综合治理、文明执法的原则。
并列原则核对
-/
def check_8245e507c89a_4 : Rule := ⟨.principles, "违法建设治理", "遵循", "统一领导", ["属地负责", "源头防控", "分类查处", "综合治理", "文明执法"]⟩
theorem rule_8245e507c89a_4 (e : Evidence) :
    review check_8245e507c89a_4 e = .unmet ↔ gap check_8245e507c89a_4 e :=
  gap_iff check_8245e507c89a_4 e
example : tests check_8245e507c89a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
