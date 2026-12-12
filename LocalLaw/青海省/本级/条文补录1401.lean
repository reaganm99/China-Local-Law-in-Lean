import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第十三条（节选）　青海湖景区内的单位和个人，应当遵守青海湖景区规划，
规划方案核对
-/
def check_ca7e241896f9_13 : Rule := ⟨.planning, "青海湖景区内的单位和个人，", "遵守", "青海湖景区规划", []⟩
theorem rule_ca7e241896f9_13 (e : Evidence) :
    review check_ca7e241896f9_13 e = .unmet ↔ gap check_ca7e241896f9_13 e :=
  gap_iff check_ca7e241896f9_13 e
example : tests check_ca7e241896f9_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第十七条（节选）　青海湖景区的建设项目应当符合青海湖景区规划要求，
规划方案核对
-/
def check_ca7e241896f9_17 : Rule := ⟨.planning, "青海湖景区的建设项目", "符合", "青海湖景区规划要求", []⟩
theorem rule_ca7e241896f9_17 (e : Evidence) :
    review check_ca7e241896f9_17 e = .unmet ↔ gap check_ca7e241896f9_17 e :=
  gap_iff check_ca7e241896f9_17 e
example : tests check_ca7e241896f9_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第七条（节选）　编制乡村振兴规划应当符合国土空间规划的要求，
规划方案核对
-/
def check_442e73224606_7 : Rule := ⟨.planning, "编制乡村振兴规划", "符合", "国土空间规划的要求", []⟩
theorem rule_442e73224606_7 (e : Evidence) :
    review check_442e73224606_7 e = .unmet ↔ gap check_442e73224606_7 e :=
  gap_iff check_442e73224606_7 e
example : tests check_442e73224606_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第四条（节选）　辅警管理应当遵循依法规范、责权明晰、严格监督、合理保障的原则。
并列原则核对
-/
def check_8259e09b21f0_4 : Rule := ⟨.principles, "辅警管理", "遵循", "依法规范", ["责权明晰", "严格监督", "合理保障"]⟩
theorem rule_8259e09b21f0_4 (e : Evidence) :
    review check_8259e09b21f0_4 e = .unmet ↔ gap check_8259e09b21f0_4 e :=
  gap_iff check_8259e09b21f0_4 e
example : tests check_8259e09b21f0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第十九条（节选）　农业机械有偿作业应当执行国家和本省规定的作业质量标准；
标准规范核对
-/
def check_1da674b2f354_19 : Rule := ⟨.technical, "农业机械有偿作业", "执行", "国家和本省规定的作业质量标准", []⟩
theorem rule_1da674b2f354_19 (e : Evidence) :
    review check_1da674b2f354_19 e = .unmet ↔ gap check_1da674b2f354_19 e :=
  gap_iff check_1da674b2f354_19 e
example : tests check_1da674b2f354_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第三条（节选）　可可西里自然遗产地的保护应当遵循科学规划、严格保护、统一管理、合理利用的原则。
并列原则核对
-/
def check_a5cdea476cfb_3 : Rule := ⟨.principles, "可可西里自然遗产地的保护", "遵循", "科学规划", ["严格保护", "统一管理", "合理利用"]⟩
theorem rule_a5cdea476cfb_3 (e : Evidence) :
    review check_a5cdea476cfb_3 e = .unmet ↔ gap check_a5cdea476cfb_3 e :=
  gap_iff check_a5cdea476cfb_3 e
example : tests check_a5cdea476cfb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第十七条（节选）　在可可西里自然遗产地的缓冲区从事科学研究、游览观光等活动，应当遵守有关法律、法规的规定。
规定要求核对
-/
def check_a5cdea476cfb_17 : Rule := ⟨.provisions, "在可可西里自然遗产地的缓冲区从事科学研究、游览观光等活动，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_a5cdea476cfb_17 (e : Evidence) :
    review check_a5cdea476cfb_17 e = .unmet ↔ gap check_a5cdea476cfb_17 e :=
  gap_iff check_a5cdea476cfb_17 e
example : tests check_a5cdea476cfb_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第三条（节选）　房屋征收与补偿应当遵循决策民主、程序正当、补偿公平、结果公开的原则。
并列原则核对
-/
def check_4379b9a28128_3 : Rule := ⟨.principles, "房屋征收与补偿", "遵循", "决策民主", ["程序正当", "补偿公平", "结果公开"]⟩
theorem rule_4379b9a28128_3 (e : Evidence) :
    review check_4379b9a28128_3 e = .unmet ↔ gap check_4379b9a28128_3 e :=
  gap_iff check_4379b9a28128_3 e
example : tests check_4379b9a28128_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第九条（节选）　对符合法定的公共利益的情形，确需征收房屋的，应当符合相关规划。
规划方案核对
-/
def check_4379b9a28128_9 : Rule := ⟨.planning, "对符合法定的公共利益的情形，确需征收房屋的，", "符合", "相关规划", []⟩
theorem rule_4379b9a28128_9 (e : Evidence) :
    review check_4379b9a28128_9 e = .unmet ↔ gap check_4379b9a28128_9 e :=
  gap_iff check_4379b9a28128_9 e
example : tests check_4379b9a28128_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第四十三条（节选）　开发利用地下空间，应当符合国土空间规划要求，
规划方案核对
-/
def check_97e01ac587f5_43 : Rule := ⟨.planning, "开发利用地下空间，", "符合", "国土空间规划要求", []⟩
theorem rule_97e01ac587f5_43 (e : Evidence) :
    review check_97e01ac587f5_43 e = .unmet ↔ gap check_97e01ac587f5_43 e :=
  gap_iff check_97e01ac587f5_43 e
example : tests check_97e01ac587f5_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第四十二条（节选）　在本省申请注册登记的机动车和省外转入登记的机动车应当符合国家机动车大气污染物排放标准。
标准规范核对
-/
def check_938f4dc14bcd_42 : Rule := ⟨.technical, "在本省申请注册登记的机动车和省外转入登记的机动车", "符合", "国家机动车大气污染物排放标准", []⟩
theorem rule_938f4dc14bcd_42 (e : Evidence) :
    review check_938f4dc14bcd_42 e = .unmet ↔ gap check_938f4dc14bcd_42 e :=
  gap_iff check_938f4dc14bcd_42 e
example : tests check_938f4dc14bcd_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第三十四条（节选）　尾矿库的建设、运行、闭库、销号和再利用应当符合国家有关规定。
规定要求核对
-/
def check_4a0c77326696_34 : Rule := ⟨.provisions, "尾矿库的建设、运行、闭库、销号和再利用", "符合", "国家有关规定", []⟩
theorem rule_4a0c77326696_34 (e : Evidence) :
    review check_4a0c77326696_34 e = .unmet ↔ gap check_4a0c77326696_34 e :=
  gap_iff check_4a0c77326696_34 e
example : tests check_4a0c77326696_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第五十三条（节选）　互联网宗教信息服务内容，应当符合有关法律、法规、规章和宗教事务管理的相关规定。
规定要求核对
-/
def check_f3c20823b84a_53 : Rule := ⟨.provisions, "互联网宗教信息服务内容，", "符合", "有关法律、法规、规章和宗教事务管理的相关规定", []⟩
theorem rule_f3c20823b84a_53 (e : Evidence) :
    review check_f3c20823b84a_53 e = .unmet ↔ gap check_f3c20823b84a_53 e :=
  gap_iff check_f3c20823b84a_53 e
example : tests check_f3c20823b84a_53 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第六十四条（节选）　宗教团体、宗教院校、宗教活动场所应当执行国家统一的财务、资产、会计、税收管理制度，
规定要求核对
-/
def check_f3c20823b84a_64 : Rule := ⟨.provisions, "宗教团体、宗教院校、宗教活动场所", "执行", "国家统一的财务、资产、会计、税收管理制度", []⟩
theorem rule_f3c20823b84a_64 (e : Evidence) :
    review check_f3c20823b84a_64 e = .unmet ↔ gap check_f3c20823b84a_64 e :=
  gap_iff check_f3c20823b84a_64 e
example : tests check_f3c20823b84a_64 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第二十一条（节选）　生产、销售的产品应当符合产品质量法律、行政法规的要求。
规定要求核对
-/
def check_21f017c20b8f_21 : Rule := ⟨.provisions, "生产、销售的产品", "符合", "产品质量法律、行政法规的要求", []⟩
theorem rule_21f017c20b8f_21 (e : Evidence) :
    review check_21f017c20b8f_21 e = .unmet ↔ gap check_21f017c20b8f_21 e :=
  gap_iff check_21f017c20b8f_21 e
example : tests check_21f017c20b8f_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第四条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_06da40a84176_4 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_06da40a84176_4 (e : Evidence) :
    review check_06da40a84176_4 e = .unmet ↔ gap check_06da40a84176_4 e :=
  gap_iff check_06da40a84176_4 e
example : tests check_06da40a84176_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第十三条（节选）　修建性详细规划应当符合控制性详细规划。
规划方案核对
-/
def check_06da40a84176_13 : Rule := ⟨.planning, "修建性详细规划", "符合", "控制性详细规划", []⟩
theorem rule_06da40a84176_13 (e : Evidence) :
    review check_06da40a84176_13 e = .unmet ↔ gap check_06da40a84176_13 e :=
  gap_iff check_06da40a84176_13 e
example : tests check_06da40a84176_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第二十四条（节选）　地下空间的开发利用应当符合规划要求，
规划方案核对
-/
def check_06da40a84176_24 : Rule := ⟨.planning, "地下空间的开发利用", "符合", "规划要求", []⟩
theorem rule_06da40a84176_24 (e : Evidence) :
    review check_06da40a84176_24 e = .unmet ↔ gap check_06da40a84176_24 e :=
  gap_iff check_06da40a84176_24 e
example : tests check_06da40a84176_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第二条（节选）　招标投标活动应当遵循公开、公平、公正和诚实信用的原则。
并列原则核对
-/
def check_d9776e78a871_2 : Rule := ⟨.principles, "招标投标活动", "遵循", "公开", ["公平", "公正和诚实信用"]⟩
theorem rule_d9776e78a871_2 (e : Evidence) :
    review check_d9776e78a871_2 e = .unmet ↔ gap check_d9776e78a871_2 e :=
  gap_iff check_d9776e78a871_2 e
example : tests check_d9776e78a871_2 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第八条（节选）　水资源开发、利用、节约、保护必须符合水资源综合规划，
规划方案核对
-/
def check_df3cae04d503_8 : Rule := ⟨.planning, "水资源开发、利用、节约、保护", "符合", "水资源综合规划", []⟩
theorem rule_df3cae04d503_8 (e : Evidence) :
    review check_df3cae04d503_8 e = .unmet ↔ gap check_df3cae04d503_8 e :=
  gap_iff check_df3cae04d503_8 e
example : tests check_df3cae04d503_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第十五条（节选）　开采地下水应当坚持统一规划、总量控制、优化配置、采补平衡的原则。
并列原则核对
-/
def check_df3cae04d503_15 : Rule := ⟨.principles, "开采地下水", "坚持", "统一规划", ["总量控制", "优化配置", "采补平衡"]⟩
theorem rule_df3cae04d503_15 (e : Evidence) :
    review check_df3cae04d503_15 e = .unmet ↔ gap check_df3cae04d503_15 e :=
  gap_iff check_df3cae04d503_15 e
example : tests check_df3cae04d503_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第七条（节选）　矿山建设工程的设计文件应当符合矿山安全规程和行业技术规范，
标准规范核对
-/
def check_92ee84967417_7 : Rule := ⟨.technical, "矿山建设工程的设计文件", "符合", "矿山安全规程和行业技术规范", []⟩
theorem rule_92ee84967417_7 (e : Evidence) :
    review check_92ee84967417_7 e = .unmet ↔ gap check_92ee84967417_7 e :=
  gap_iff check_92ee84967417_7 e
example : tests check_92ee84967417_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第三条（节选）　道路交通安全工作，应当遵循依法管理、方便群众的原则，
并列原则核对
-/
def check_066e86fbdc3a_3 : Rule := ⟨.principles, "道路交通安全工作，", "遵循", "依法管理", ["方便群众"]⟩
theorem rule_066e86fbdc3a_3 (e : Evidence) :
    review check_066e86fbdc3a_3 e = .unmet ↔ gap check_066e86fbdc3a_3 e :=
  gap_iff check_066e86fbdc3a_3 e
example : tests check_066e86fbdc3a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第二十四条（节选）　机动车驾驶人应当遵守道路交通安全法律、法规的规定，
规定要求核对
-/
def check_066e86fbdc3a_24 : Rule := ⟨.provisions, "机动车驾驶人", "遵守", "道路交通安全法律、法规的规定", []⟩
theorem rule_066e86fbdc3a_24 (e : Evidence) :
    review check_066e86fbdc3a_24 e = .unmet ↔ gap check_066e86fbdc3a_24 e :=
  gap_iff check_066e86fbdc3a_24 e
example : tests check_066e86fbdc3a_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第二十六条（节选）　道路、停车场和道路配套设施的规划、设计、建设，应当符合道路交通安全、畅通的要求，
规定要求核对
-/
def check_066e86fbdc3a_26 : Rule := ⟨.provisions, "道路、停车场和道路配套设施的规划、设计、建设，", "符合", "道路交通安全、畅通的要求", []⟩
theorem rule_066e86fbdc3a_26 (e : Evidence) :
    review check_066e86fbdc3a_26 e = .unmet ↔ gap check_066e86fbdc3a_26 e :=
  gap_iff check_066e86fbdc3a_26 e
example : tests check_066e86fbdc3a_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第四条（节选）　建筑市场应当遵循统一、开放、竞争、有序的原则。
并列原则核对
-/
def check_37664d9b87a1_4 : Rule := ⟨.principles, "建筑市场", "遵循", "统一", ["开放", "竞争", "有序"]⟩
theorem rule_37664d9b87a1_4 (e : Evidence) :
    review check_37664d9b87a1_4 e = .unmet ↔ gap check_37664d9b87a1_4 e :=
  gap_iff check_37664d9b87a1_4 e
example : tests check_37664d9b87a1_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第六条（节选）　户外广告的设置必须符合广告设置规划的要求，
规划方案核对
-/
def check_0466b24a3275_6 : Rule := ⟨.planning, "户外广告的设置", "符合", "广告设置规划的要求", []⟩
theorem rule_0466b24a3275_6 (e : Evidence) :
    review check_0466b24a3275_6 e = .unmet ↔ gap check_0466b24a3275_6 e :=
  gap_iff check_0466b24a3275_6 e
example : tests check_0466b24a3275_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第四十八条（节选）　讲解词内容应当符合国家有关规定，
规定要求核对
-/
def check_6b7d01b36648_48 : Rule := ⟨.provisions, "讲解词内容", "符合", "国家有关规定", []⟩
theorem rule_6b7d01b36648_48 (e : Evidence) :
    review check_6b7d01b36648_48 e = .unmet ↔ gap check_6b7d01b36648_48 e :=
  gap_iff check_6b7d01b36648_48 e
example : tests check_6b7d01b36648_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第四十五条（节选）　校外托管、临时看护机构向未成年人提供餐饮、休息和接送等服务应当符合国家和本省有关规定。
规定要求核对
-/
def check_d6fcc620bbf9_45 : Rule := ⟨.provisions, "校外托管、临时看护机构向未成年人提供餐饮、休息和接送等服务", "符合", "国家和本省有关规定", []⟩
theorem rule_d6fcc620bbf9_45 (e : Evidence) :
    review check_d6fcc620bbf9_45 e = .unmet ↔ gap check_d6fcc620bbf9_45 e :=
  gap_iff check_d6fcc620bbf9_45 e
example : tests check_d6fcc620bbf9_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第十八条（节选）　档案馆应当遵循安全可控、分级分类、需求导向、创新赋能的原则，
并列原则核对
-/
def check_fe9300b3a859_18 : Rule := ⟨.principles, "档案馆", "遵循", "安全可控", ["分级分类", "需求导向", "创新赋能"]⟩
theorem rule_fe9300b3a859_18 (e : Evidence) :
    review check_fe9300b3a859_18 e = .unmet ↔ gap check_fe9300b3a859_18 e :=
  gap_iff check_fe9300b3a859_18 e
example : tests check_fe9300b3a859_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第三条（节选）　民用机场管理应当遵循统筹协调、科学规划、安全规范、优质服务的原则。
并列原则核对
-/
def check_a87929740bc3_3 : Rule := ⟨.principles, "民用机场管理", "遵循", "统筹协调", ["科学规划", "安全规范", "优质服务"]⟩
theorem rule_a87929740bc3_3 (e : Evidence) :
    review check_a87929740bc3_3 e = .unmet ↔ gap check_a87929740bc3_3 e :=
  gap_iff check_a87929740bc3_3 e
example : tests check_a87929740bc3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第三十三条（节选）　运输机场内的经营者应当遵守相关法律、法规规定，
规定要求核对
-/
def check_a87929740bc3_33 : Rule := ⟨.provisions, "运输机场内的经营者", "遵守", "相关法律、法规规定", []⟩
theorem rule_a87929740bc3_33 (e : Evidence) :
    review check_a87929740bc3_33 e = .unmet ↔ gap check_a87929740bc3_33 e :=
  gap_iff check_a87929740bc3_33 e
example : tests check_a87929740bc3_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第十二条（节选）　生产、销售的货物运输车辆外廓尺寸、轴荷、质量限值等，应当符合机动车国家安全技术标准。
标准规范核对
-/
def check_673cae17021f_12 : Rule := ⟨.technical, "生产、销售的货物运输车辆外廓尺寸、轴荷、质量限值等，", "符合", "机动车国家安全技术标准", []⟩
theorem rule_673cae17021f_12 (e : Evidence) :
    review check_673cae17021f_12 e = .unmet ↔ gap check_673cae17021f_12 e :=
  gap_iff check_673cae17021f_12 e
example : tests check_673cae17021f_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第二十九条（节选）　搭建临时建筑物、构筑物应当符合消防安全要求，
规定要求核对
-/
def check_355d2b53d59e_29 : Rule := ⟨.provisions, "搭建临时建筑物、构筑物", "符合", "消防安全要求", []⟩
theorem rule_355d2b53d59e_29 (e : Evidence) :
    review check_355d2b53d59e_29 e = .unmet ↔ gap check_355d2b53d59e_29 e :=
  gap_iff check_355d2b53d59e_29 e
example : tests check_355d2b53d59e_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第三十一条（节选）　文物保护单位、宗教活动场所应当遵守消防安全规定，
规定要求核对
-/
def check_355d2b53d59e_31 : Rule := ⟨.provisions, "文物保护单位、宗教活动场所", "遵守", "消防安全规定", []⟩
theorem rule_355d2b53d59e_31 (e : Evidence) :
    review check_355d2b53d59e_31 e = .unmet ↔ gap check_355d2b53d59e_31 e :=
  gap_iff check_355d2b53d59e_31 e
example : tests check_355d2b53d59e_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第三十五条（节选）　单位和个人敷设电气线路、使用电器产品和燃气用具应当符合消防安全规定，
规定要求核对
-/
def check_355d2b53d59e_35 : Rule := ⟨.provisions, "单位和个人敷设电气线路、使用电器产品和燃气用具", "符合", "消防安全规定", []⟩
theorem rule_355d2b53d59e_35 (e : Evidence) :
    review check_355d2b53d59e_35 e = .unmet ↔ gap check_355d2b53d59e_35 e :=
  gap_iff check_355d2b53d59e_35 e
example : tests check_355d2b53d59e_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第十一条（节选）　清洁能源产业发展相关规划应当符合国土空间规划、生态环境保护规划、水利规划等的要求。
规定要求核对
-/
def check_949359fca10f_11 : Rule := ⟨.provisions, "清洁能源产业发展相关规划", "符合", "国土空间规划、生态环境保护规划、水利规划等的要求", []⟩
theorem rule_949359fca10f_11 (e : Evidence) :
    review check_949359fca10f_11 e = .unmet ↔ gap check_949359fca10f_11 e :=
  gap_iff check_949359fca10f_11 e
example : tests check_949359fca10f_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第四十六条（节选）　湟水流域沿河修建的厕所应当符合国家卫生厕所标准，
标准规范核对
-/
def check_886bc59cec07_46 : Rule := ⟨.technical, "湟水流域沿河修建的厕所", "符合", "国家卫生厕所标准", []⟩
theorem rule_886bc59cec07_46 (e : Evidence) :
    review check_886bc59cec07_46 e = .unmet ↔ gap check_886bc59cec07_46 e :=
  gap_iff check_886bc59cec07_46 e
example : tests check_886bc59cec07_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第三条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，
并列原则核对
-/
def check_5b2da4494e73_3 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_5b2da4494e73_3 (e : Evidence) :
    review check_5b2da4494e73_3 e = .unmet ↔ gap check_5b2da4494e73_3 e :=
  gap_iff check_5b2da4494e73_3 e
example : tests check_5b2da4494e73_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第二十七条（节选）　湿地利用应当符合有关规划，
规划方案核对
-/
def check_5b2da4494e73_27 : Rule := ⟨.planning, "湿地利用", "符合", "有关规划", []⟩
theorem rule_5b2da4494e73_27 (e : Evidence) :
    review check_5b2da4494e73_27 e = .unmet ↔ gap check_5b2da4494e73_27 e :=
  gap_iff check_5b2da4494e73_27 e
example : tests check_5b2da4494e73_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第十四条（节选）　信息通信、消防、电梯、安全防范、环卫、邮政等附属设施设备的配置应当符合国家技术标准和专业技术规范。
标准规范核对
-/
def check_e5747f0801cf_14 : Rule := ⟨.technical, "信息通信、消防、电梯、安全防范、环卫、邮政等附属设施设备的配置", "符合", "国家技术标准和专业技术规范", []⟩
theorem rule_e5747f0801cf_14 (e : Evidence) :
    review check_e5747f0801cf_14 e = .unmet ↔ gap check_e5747f0801cf_14 e :=
  gap_iff check_e5747f0801cf_14 e
example : tests check_e5747f0801cf_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第五十七条（节选）　畜禽养殖场、养殖小区、定点屠宰企业等的选址、建设和管理应当符合有关法律法规规定。
规定要求核对
-/
def check_d11045ed66cf_57 : Rule := ⟨.provisions, "畜禽养殖场、养殖小区、定点屠宰企业等的选址、建设和管理", "符合", "有关法律法规规定", []⟩
theorem rule_d11045ed66cf_57 (e : Evidence) :
    review check_d11045ed66cf_57 e = .unmet ↔ gap check_d11045ed66cf_57 e :=
  gap_iff check_d11045ed66cf_57 e
example : tests check_d11045ed66cf_57 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第三条（节选）　电信设施建设与保护应当遵循科学规划、合理布局、共建共享、统一保护、节约环保的原则。
并列原则核对
-/
def check_78c568db1442_3 : Rule := ⟨.principles, "电信设施建设与保护", "遵循", "科学规划", ["合理布局", "共建共享", "统一保护", "节约环保"]⟩
theorem rule_78c568db1442_3 (e : Evidence) :
    review check_78c568db1442_3 e = .unmet ↔ gap check_78c568db1442_3 e :=
  gap_iff check_78c568db1442_3 e
example : tests check_78c568db1442_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第十四条（节选）　电信设施建设应当执行国家通信工程建设强制性标准，
标准规范核对
-/
def check_78c568db1442_14 : Rule := ⟨.technical, "电信设施建设", "执行", "国家通信工程建设强制性标准", []⟩
theorem rule_78c568db1442_14 (e : Evidence) :
    review check_78c568db1442_14 e = .unmet ↔ gap check_78c568db1442_14 e :=
  gap_iff check_78c568db1442_14 e
example : tests check_78c568db1442_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第三十一条（节选）　电梯的检验检测应当遵守法律、法规的规定，
规定要求核对
-/
def check_f59bb485620d_31 : Rule := ⟨.provisions, "电梯的检验检测", "遵守", "法律、法规的规定", []⟩
theorem rule_f59bb485620d_31 (e : Evidence) :
    review check_f59bb485620d_31 e = .unmet ↔ gap check_f59bb485620d_31 e :=
  gap_iff check_f59bb485620d_31 e
example : tests check_f59bb485620d_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第八条（节选）　畜禽定点屠宰厂（场）点的选址，应当符合国土空间规划和生态环境保护要求，
规定要求核对
-/
def check_0c10d2f0eeb1_8 : Rule := ⟨.provisions, "畜禽定点屠宰厂（场）点的选址，", "符合", "国土空间规划和生态环境保护要求", []⟩
theorem rule_0c10d2f0eeb1_8 (e : Evidence) :
    review check_0c10d2f0eeb1_8 e = .unmet ↔ gap check_0c10d2f0eeb1_8 e :=
  gap_iff check_0c10d2f0eeb1_8 e
example : tests check_0c10d2f0eeb1_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第三十七条（节选）　畜禽屠宰涉及清真食品的，还应当遵守《青海省清真食品生产经营管理条例》的规定。
规定要求核对
-/
def check_0c10d2f0eeb1_37 : Rule := ⟨.provisions, "畜禽屠宰涉及清真食品的，还", "遵守", "《青海省清真食品生产经营管理条例》的规定", []⟩
theorem rule_0c10d2f0eeb1_37 (e : Evidence) :
    review check_0c10d2f0eeb1_37 e = .unmet ↔ gap check_0c10d2f0eeb1_37 e :=
  gap_iff check_0c10d2f0eeb1_37 e
example : tests check_0c10d2f0eeb1_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第九条（节选）　编制绿化规划，应当坚持全面规划、突出重点、分类指导、分步实施的原则，
并列原则核对
-/
def check_485e4db4bdc5_9 : Rule := ⟨.principles, "编制绿化规划，", "坚持", "全面规划", ["突出重点", "分类指导", "分步实施"]⟩
theorem rule_485e4db4bdc5_9 (e : Evidence) :
    review check_485e4db4bdc5_9 e = .unmet ↔ gap check_485e4db4bdc5_9 e :=
  gap_iff check_485e4db4bdc5_9 e
example : tests check_485e4db4bdc5_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第三条（节选）　行政执法监督工作应当遵循合法公正、有错必纠、协同高效、监督为民的原则，
并列原则核对
-/
def check_5b672b06cc6b_3 : Rule := ⟨.principles, "行政执法监督工作", "遵循", "合法公正", ["有错必纠", "协同高效", "监督为民"]⟩
theorem rule_5b672b06cc6b_3 (e : Evidence) :
    review check_5b672b06cc6b_3 e = .unmet ↔ gap check_5b672b06cc6b_3 e :=
  gap_iff check_5b672b06cc6b_3 e
example : tests check_5b672b06cc6b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第七条（节选）　行政机构设置和调整，应当符合职能明确、分工合理、机构精简和加强政府宏观调控、社会管理、市场监督、公共服务的要求，
规定要求核对
-/
def check_889904a46535_7 : Rule := ⟨.provisions, "行政机构设置和调整，", "符合", "职能明确、分工合理、机构精简和加强政府宏观调控、社会管理、市场监督、公共服务的要求", []⟩
theorem rule_889904a46535_7 (e : Evidence) :
    review check_889904a46535_7 e = .unmet ↔ gap check_889904a46535_7 e :=
  gap_iff check_889904a46535_7 e
example : tests check_889904a46535_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第十五条（节选）　邮件处理场所和快件处理场所的设计、建设和改造，应当符合国家安全机关和海关依法履行职责的要求。
规定要求核对
-/
def check_66dc5d6ff3a0_15 : Rule := ⟨.provisions, "邮件处理场所和快件处理场所的设计、建设和改造，", "符合", "国家安全机关和海关依法履行职责的要求", []⟩
theorem rule_66dc5d6ff3a0_15 (e : Evidence) :
    review check_66dc5d6ff3a0_15 e = .unmet ↔ gap check_66dc5d6ff3a0_15 e :=
  gap_iff check_66dc5d6ff3a0_15 e
example : tests check_66dc5d6ff3a0_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第二十一条（节选）　代表性项目认定实行专家评审制度，评审工作应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_5c83bb455641_21 : Rule := ⟨.principles, "代表性项目认定实行专家评审制度，评审工作", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_5c83bb455641_21 (e : Evidence) :
    review check_5c83bb455641_21 e = .unmet ↔ gap check_5c83bb455641_21 e :=
  gap_iff check_5c83bb455641_21 e
example : tests check_5c83bb455641_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第三条（节选）　饮用水水源保护应当遵循科学规划、保护优先、综合治理、强化监管、确保安全的原则。
并列原则核对
-/
def check_138ffd036f79_3 : Rule := ⟨.principles, "饮用水水源保护", "遵循", "科学规划", ["保护优先", "综合治理", "强化监管", "确保安全"]⟩
theorem rule_138ffd036f79_3 (e : Evidence) :
    review check_138ffd036f79_3 e = .unmet ↔ gap check_138ffd036f79_3 e :=
  gap_iff check_138ffd036f79_3 e
example : tests check_138ffd036f79_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第十三条（节选）　饮用水水源保护区的水质应当符合国家规定的水质标准。
标准规范核对
-/
def check_138ffd036f79_13 : Rule := ⟨.technical, "饮用水水源保护区的水质", "符合", "国家规定的水质标准", []⟩
theorem rule_138ffd036f79_13 (e : Evidence) :
    review check_138ffd036f79_13 e = .unmet ↔ gap check_138ffd036f79_13 e :=
  gap_iff check_138ffd036f79_13 e
example : tests check_138ffd036f79_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第十一条（节选）　高原美丽城镇建设规划，应当符合国土空间规划，
规划方案核对
-/
def check_c25e3eea7ada_11 : Rule := ⟨.planning, "高原美丽城镇建设规划，", "符合", "国土空间规划", []⟩
theorem rule_c25e3eea7ada_11 (e : Evidence) :
    review check_c25e3eea7ada_11 e = .unmet ↔ gap check_c25e3eea7ada_11 e :=
  gap_iff check_c25e3eea7ada_11 e
example : tests check_c25e3eea7ada_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第二十条（节选）　新建、改建、扩建城镇道路、民用建筑、公共场所、公共交通设施，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_c25e3eea7ada_20 : Rule := ⟨.technical, "新建、改建、扩建城镇道路、民用建筑、公共场所、公共交通设施，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_c25e3eea7ada_20 (e : Evidence) :
    review check_c25e3eea7ada_20 e = .unmet ↔ gap check_c25e3eea7ada_20 e :=
  gap_iff check_c25e3eea7ada_20 e
example : tests check_c25e3eea7ada_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
