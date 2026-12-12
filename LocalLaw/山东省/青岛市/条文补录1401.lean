import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第四十八条（节选）　政府有关部门应当遵循合法、客观、关联、适当的原则，
并列原则核对
-/
def check_a7b60cb15b17_48 : Rule := ⟨.principles, "政府有关部门", "遵循", "合法", ["客观", "关联", "适当"]⟩
theorem rule_a7b60cb15b17_48 (e : Evidence) :
    review check_a7b60cb15b17_48 e = .unmet ↔ gap check_a7b60cb15b17_48 e :=
  gap_iff check_a7b60cb15b17_48 e
example : tests check_a7b60cb15b17_48 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第十条（节选）　民办中小学校的设立应当符合当地教育需求和教育事业发展规划，
规划方案核对
-/
def check_ac34d7313b31_10 : Rule := ⟨.planning, "民办中小学校的设立", "符合", "当地教育需求和教育事业发展规划", []⟩
theorem rule_ac34d7313b31_10 (e : Evidence) :
    review check_ac34d7313b31_10 e = .unmet ↔ gap check_ac34d7313b31_10 e :=
  gap_iff check_ac34d7313b31_10 e
example : tests check_ac34d7313b31_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第七条（节选）　产业工人应当遵守宪法和法律法规，
规定要求核对
-/
def check_e801fdbc44eb_7 : Rule := ⟨.provisions, "产业工人", "遵守", "宪法和法律法规", []⟩
theorem rule_e801fdbc44eb_7 (e : Evidence) :
    review check_e801fdbc44eb_7 e = .unmet ↔ gap check_e801fdbc44eb_7 e :=
  gap_iff check_e801fdbc44eb_7 e
example : tests check_e801fdbc44eb_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第三条（节选）　停车场工作应当坚持统筹规划、分类施策、政府引导、社会共治的原则，
并列原则核对
-/
def check_709e18a77cb9_3 : Rule := ⟨.principles, "停车场工作", "坚持", "统筹规划", ["分类施策", "政府引导", "社会共治"]⟩
theorem rule_709e18a77cb9_3 (e : Evidence) :
    review check_709e18a77cb9_3 e = .unmet ↔ gap check_709e18a77cb9_3 e :=
  gap_iff check_709e18a77cb9_3 e
example : tests check_709e18a77cb9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第十七条（节选）　重建、改建的公共体育场地设施应当符合规划要求，
规划方案核对
-/
def check_ee8c890a4a03_17 : Rule := ⟨.planning, "重建、改建的公共体育场地设施", "符合", "规划要求", []⟩
theorem rule_ee8c890a4a03_17 (e : Evidence) :
    review check_ee8c890a4a03_17 e = .unmet ↔ gap check_ee8c890a4a03_17 e :=
  gap_iff check_ee8c890a4a03_17 e
example : tests check_ee8c890a4a03_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第九条（节选）　新建、改建、扩建建筑面积一万平方米以上的大型商品流通市场，应当符合商品流通市场专项规划，
规划方案核对
-/
def check_6334d38d8d0a_9 : Rule := ⟨.planning, "新建、改建、扩建建筑面积一万平方米以上的大型商品流通市场，", "符合", "商品流通市场专项规划", []⟩
theorem rule_6334d38d8d0a_9 (e : Evidence) :
    review check_6334d38d8d0a_9 e = .unmet ↔ gap check_6334d38d8d0a_9 e :=
  gap_iff check_6334d38d8d0a_9 e
example : tests check_6334d38d8d0a_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第三条（节选）　房屋征收与补偿，应当遵循决策民主、程序正当、补偿公平、结果公开的原则。
并列原则核对
-/
def check_a5073362bb07_3 : Rule := ⟨.principles, "房屋征收与补偿，", "遵循", "决策民主", ["程序正当", "补偿公平", "结果公开"]⟩
theorem rule_a5073362bb07_3 (e : Evidence) :
    review check_a5073362bb07_3 e = .unmet ↔ gap check_a5073362bb07_3 e :=
  gap_iff check_a5073362bb07_3 e
example : tests check_a5073362bb07_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第二十条（节选）　地名标志的样式、布局、书写内容，应当符合国家规定的标准。
标准规范核对
-/
def check_757790bf5f3e_20 : Rule := ⟨.technical, "地名标志的样式、布局、书写内容，", "符合", "国家规定的标准", []⟩
theorem rule_757790bf5f3e_20 (e : Evidence) :
    review check_757790bf5f3e_20 e = .unmet ↔ gap check_757790bf5f3e_20 e :=
  gap_iff check_757790bf5f3e_20 e
example : tests check_757790bf5f3e_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第十条（节选）　对特定区域的保护、利用和管理，应当符合法律、法规和特定区域规划的要求。
规划方案核对
-/
def check_01de1bcc0d36_10 : Rule := ⟨.planning, "对特定区域的保护、利用和管理，", "符合", "法律、法规和特定区域规划的要求", []⟩
theorem rule_01de1bcc0d36_10 (e : Evidence) :
    review check_01de1bcc0d36_10 e = .unmet ↔ gap check_01de1bcc0d36_10 e :=
  gap_iff check_01de1bcc0d36_10 e
example : tests check_01de1bcc0d36_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第十二条（节选）　编制城乡规划应当遵守法律、法规的规定，
规定要求核对
-/
def check_01de1bcc0d36_12 : Rule := ⟨.provisions, "编制城乡规划", "遵守", "法律、法规的规定", []⟩
theorem rule_01de1bcc0d36_12 (e : Evidence) :
    review check_01de1bcc0d36_12 e = .unmet ↔ gap check_01de1bcc0d36_12 e :=
  gap_iff check_01de1bcc0d36_12 e
example : tests check_01de1bcc0d36_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第三十条（节选）　建设单位编制的施工图应当符合建设工程规划许可证核准的建设工程设计方案。
规划方案核对
-/
def check_01de1bcc0d36_30 : Rule := ⟨.planning, "建设单位编制的施工图", "符合", "建设工程规划许可证核准的建设工程设计方案", []⟩
theorem rule_01de1bcc0d36_30 (e : Evidence) :
    review check_01de1bcc0d36_30 e = .unmet ↔ gap check_01de1bcc0d36_30 e :=
  gap_iff check_01de1bcc0d36_30 e
example : tests check_01de1bcc0d36_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第三十六条（节选）　户外广告的设置应当符合户外广告设施专项规划的要求。
规划方案核对
-/
def check_01de1bcc0d36_36 : Rule := ⟨.planning, "户外广告的设置", "符合", "户外广告设施专项规划的要求", []⟩
theorem rule_01de1bcc0d36_36 (e : Evidence) :
    review check_01de1bcc0d36_36 e = .unmet ↔ gap check_01de1bcc0d36_36 e :=
  gap_iff check_01de1bcc0d36_36 e
example : tests check_01de1bcc0d36_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第四十五条（节选）　确需改变建筑物使用性质的，应当符合控制性详细规划以及相关专项规划的强制性要求，
规定要求核对
-/
def check_01de1bcc0d36_45 : Rule := ⟨.provisions, "确需改变建筑物使用性质的，", "符合", "控制性详细规划以及相关专项规划的强制性要求", []⟩
theorem rule_01de1bcc0d36_45 (e : Evidence) :
    review check_01de1bcc0d36_45 e = .unmet ↔ gap check_01de1bcc0d36_45 e :=
  gap_iff check_01de1bcc0d36_45 e
example : tests check_01de1bcc0d36_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第四十七条（节选）　特色风貌保护，应当遵循科学规划、整体保护、严格保护的原则，
并列原则核对
-/
def check_01de1bcc0d36_47 : Rule := ⟨.principles, "特色风貌保护，", "遵循", "科学规划", ["整体保护", "严格保护"]⟩
theorem rule_01de1bcc0d36_47 (e : Evidence) :
    review check_01de1bcc0d36_47 e = .unmet ↔ gap check_01de1bcc0d36_47 e :=
  gap_iff check_01de1bcc0d36_47 e
example : tests check_01de1bcc0d36_47 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第二十三条（节选）　供水压力应当符合规定的标准。
标准规范核对
-/
def check_4b925ffb6665_23 : Rule := ⟨.technical, "供水压力", "符合", "规定的标准", []⟩
theorem rule_4b925ffb6665_23 (e : Evidence) :
    review check_4b925ffb6665_23 e = .unmet ↔ gap check_4b925ffb6665_23 e :=
  gap_iff check_4b925ffb6665_23 e
example : tests check_4b925ffb6665_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第三十八条（节选）　接入城市公共供水管网的海水淡化水水质应当符合国家生活饮用水水质标准。
标准规范核对
-/
def check_4b925ffb6665_38 : Rule := ⟨.technical, "接入城市公共供水管网的海水淡化水水质", "符合", "国家生活饮用水水质标准", []⟩
theorem rule_4b925ffb6665_38 (e : Evidence) :
    review check_4b925ffb6665_38 e = .unmet ↔ gap check_4b925ffb6665_38 e :=
  gap_iff check_4b925ffb6665_38 e
example : tests check_4b925ffb6665_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第六条（节选）　城市公共汽车客运所使用的车辆应当符合环境保护法律、法规的规定。
规定要求核对
-/
def check_aad1d9883f2f_6 : Rule := ⟨.provisions, "城市公共汽车客运所使用的车辆", "符合", "环境保护法律、法规的规定", []⟩
theorem rule_aad1d9883f2f_6 (e : Evidence) :
    review check_aad1d9883f2f_6 e = .unmet ↔ gap check_aad1d9883f2f_6 e :=
  gap_iff check_aad1d9883f2f_6 e
example : tests check_aad1d9883f2f_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第十三条（节选）　新建、扩建、改建城市公共汽车客运服务设施,应当执行国家有关技术标准和规范。
规定要求核对
-/
def check_aad1d9883f2f_13 : Rule := ⟨.provisions, "新建、扩建、改建城市公共汽车客运服务设施,", "执行", "国家有关技术标准和规范", []⟩
theorem rule_aad1d9883f2f_13 (e : Evidence) :
    review check_aad1d9883f2f_13 e = .unmet ↔ gap check_aad1d9883f2f_13 e :=
  gap_iff check_aad1d9883f2f_13 e
example : tests check_aad1d9883f2f_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第三条（节选）　地下管线管理应当遵循统一规划、统筹建设、分工负责、信息共享、保障安全的原则。
并列原则核对
-/
def check_73108cbece54_3 : Rule := ⟨.principles, "地下管线管理", "遵循", "统一规划", ["统筹建设", "分工负责", "信息共享", "保障安全"]⟩
theorem rule_73108cbece54_3 (e : Evidence) :
    review check_73108cbece54_3 e = .unmet ↔ gap check_73108cbece54_3 e :=
  gap_iff check_73108cbece54_3 e
example : tests check_73108cbece54_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第四十条（节选）　地下管线信息的存储、处理、传递、使用、销毁应当符合国家有关保密规定。
规定要求核对
-/
def check_73108cbece54_40 : Rule := ⟨.provisions, "地下管线信息的存储、处理、传递、使用、销毁", "符合", "国家有关保密规定", []⟩
theorem rule_73108cbece54_40 (e : Evidence) :
    review check_73108cbece54_40 e = .unmet ↔ gap check_73108cbece54_40 e :=
  gap_iff check_73108cbece54_40 e
example : tests check_73108cbece54_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第三条（节选）　城市风貌保护应当遵循科学规划、整体保护、严格保护的原则，
并列原则核对
-/
def check_f8e0212388ad_3 : Rule := ⟨.principles, "城市风貌保护", "遵循", "科学规划", ["整体保护", "严格保护"]⟩
theorem rule_f8e0212388ad_3 (e : Evidence) :
    review check_f8e0212388ad_3 e = .unmet ↔ gap check_f8e0212388ad_3 e :=
  gap_iff check_f8e0212388ad_3 e
example : tests check_f8e0212388ad_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第十七条（节选）　排入污水管道的污水应当符合相关排放标准。
标准规范核对
-/
def check_4b3429cc2146_17 : Rule := ⟨.technical, "排入污水管道的污水", "符合", "相关排放标准", []⟩
theorem rule_4b3429cc2146_17 (e : Evidence) :
    review check_4b3429cc2146_17 e = .unmet ↔ gap check_4b3429cc2146_17 e :=
  gap_iff check_4b3429cc2146_17 e
example : tests check_4b3429cc2146_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第十条（节选）　幼儿园的建设，应当执行国家、省规定的设计规范和建设标准，
标准规范核对
-/
def check_a2ace94286c2_10 : Rule := ⟨.technical, "幼儿园的建设，", "执行", "国家、省规定的设计规范和建设标准", []⟩
theorem rule_a2ace94286c2_10 (e : Evidence) :
    review check_a2ace94286c2_10 e = .unmet ↔ gap check_a2ace94286c2_10 e :=
  gap_iff check_a2ace94286c2_10 e
example : tests check_a2ace94286c2_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第十四条（节选）　拆除、搬迁幼儿园，应当符合学前教育设施布局专项规划的要求，
规划方案核对
-/
def check_a2ace94286c2_14 : Rule := ⟨.planning, "拆除、搬迁幼儿园，", "符合", "学前教育设施布局专项规划的要求", []⟩
theorem rule_a2ace94286c2_14 (e : Evidence) :
    review check_a2ace94286c2_14 e = .unmet ↔ gap check_a2ace94286c2_14 e :=
  gap_iff check_a2ace94286c2_14 e
example : tests check_a2ace94286c2_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第二十九条（节选）　幼儿园提供的食品、玩（教）具、生活设施以及用品，应当符合国家、省食品安全标准和产品质量标准。
标准规范核对
-/
def check_a2ace94286c2_29 : Rule := ⟨.technical, "幼儿园提供的食品、玩（教）具、生活设施以及用品，", "符合", "国家、省食品安全标准和产品质量标准", []⟩
theorem rule_a2ace94286c2_29 (e : Evidence) :
    review check_a2ace94286c2_29 e = .unmet ↔ gap check_a2ace94286c2_29 e :=
  gap_iff check_a2ace94286c2_29 e
example : tests check_a2ace94286c2_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第四条（节选）　生产经营单位对本单位的安全生产承担主体责任，必须遵守安全生产法律法规，
规定要求核对
-/
def check_95956739203e_4 : Rule := ⟨.provisions, "生产经营单位对本单位的安全生产承担主体责任，", "遵守", "安全生产法律法规", []⟩
theorem rule_95956739203e_4 (e : Evidence) :
    review check_95956739203e_4 e = .unmet ↔ gap check_95956739203e_4 e :=
  gap_iff check_95956739203e_4 e
example : tests check_95956739203e_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第十四条（节选）　建（构）筑物、道路、广场以及其他场所、设施，应当符合国家和本市规定的城市容貌标准。
标准规范核对
-/
def check_eabe4aa2086b_14 : Rule := ⟨.technical, "建（构）筑物、道路、广场以及其他场所、设施，", "符合", "国家和本市规定的城市容貌标准", []⟩
theorem rule_eabe4aa2086b_14 (e : Evidence) :
    review check_eabe4aa2086b_14 e = .unmet ↔ gap check_eabe4aa2086b_14 e :=
  gap_iff check_eabe4aa2086b_14 e
example : tests check_eabe4aa2086b_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第三十八条（节选）　夜景照明设施、户外广告、招牌等的照明设计应当符合相关技术规范，
标准规范核对
-/
def check_eabe4aa2086b_38 : Rule := ⟨.technical, "夜景照明设施、户外广告、招牌等的照明设计", "符合", "相关技术规范", []⟩
theorem rule_eabe4aa2086b_38 (e : Evidence) :
    review check_eabe4aa2086b_38 e = .unmet ↔ gap check_eabe4aa2086b_38 e :=
  gap_iff check_eabe4aa2086b_38 e
example : tests check_eabe4aa2086b_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第四十三条（节选）　废弃物处理设施的设置应当符合国土空间规划和环境保护要求。
规定要求核对
-/
def check_eabe4aa2086b_43 : Rule := ⟨.provisions, "废弃物处理设施的设置", "符合", "国土空间规划和环境保护要求", []⟩
theorem rule_eabe4aa2086b_43 (e : Evidence) :
    review check_eabe4aa2086b_43 e = .unmet ↔ gap check_eabe4aa2086b_43 e :=
  gap_iff check_eabe4aa2086b_43 e
example : tests check_eabe4aa2086b_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第十七条（节选）　开发旅游资源应当遵守有关法律法规的规定，
规定要求核对
-/
def check_bf7935d78eee_17 : Rule := ⟨.provisions, "开发旅游资源", "遵守", "有关法律法规的规定", []⟩
theorem rule_bf7935d78eee_17 (e : Evidence) :
    review check_bf7935d78eee_17 e = .unmet ↔ gap check_bf7935d78eee_17 e :=
  gap_iff check_bf7935d78eee_17 e
example : tests check_bf7935d78eee_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第四十三条（节选）　客运索道、大型游乐设施等特种设备，应当符合法律法规和国家规定的相关标准，
标准规范核对
-/
def check_bf7935d78eee_43 : Rule := ⟨.technical, "客运索道、大型游乐设施等特种设备，", "符合", "法律法规和国家规定的相关标准", []⟩
theorem rule_bf7935d78eee_43 (e : Evidence) :
    review check_bf7935d78eee_43 e = .unmet ↔ gap check_bf7935d78eee_43 e :=
  gap_iff check_bf7935d78eee_43 e
example : tests check_bf7935d78eee_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第七条（节选）　可利用无居民海岛的保护和利用规划应当符合省域海岛保护规划要求。
规划方案核对
-/
def check_73d64131dfb5_7 : Rule := ⟨.planning, "可利用无居民海岛的保护和利用规划", "符合", "省域海岛保护规划要求", []⟩
theorem rule_73d64131dfb5_7 (e : Evidence) :
    review check_73d64131dfb5_7 e = .unmet ↔ gap check_73d64131dfb5_7 e :=
  gap_iff check_73d64131dfb5_7 e
example : tests check_73d64131dfb5_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第五条（节选）　机动车驾驶员培训管理应当遵循依法、公开、公平、公正、便民的原则。
并列原则核对
-/
def check_9b9ed1827e16_5 : Rule := ⟨.principles, "机动车驾驶员培训管理", "遵循", "依法", ["公开", "公平", "公正", "便民"]⟩
theorem rule_9b9ed1827e16_5 (e : Evidence) :
    review check_9b9ed1827e16_5 e = .unmet ↔ gap check_9b9ed1827e16_5 e :=
  gap_iff check_9b9ed1827e16_5 e
example : tests check_9b9ed1827e16_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第二十二条（节选）　学员应当遵守培训经营者的管理制度，
规定要求核对
-/
def check_9b9ed1827e16_22 : Rule := ⟨.provisions, "学员", "遵守", "培训经营者的管理制度", []⟩
theorem rule_9b9ed1827e16_22 (e : Evidence) :
    review check_9b9ed1827e16_22 e = .unmet ↔ gap check_9b9ed1827e16_22 e :=
  gap_iff check_9b9ed1827e16_22 e
example : tests check_9b9ed1827e16_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第二十四条（节选）　培训经营者应当遵守国家价格管理有关规定，
规定要求核对
-/
def check_9b9ed1827e16_24 : Rule := ⟨.provisions, "培训经营者", "遵守", "国家价格管理有关规定", []⟩
theorem rule_9b9ed1827e16_24 (e : Evidence) :
    review check_9b9ed1827e16_24 e = .unmet ↔ gap check_9b9ed1827e16_24 e :=
  gap_iff check_9b9ed1827e16_24 e
example : tests check_9b9ed1827e16_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第五条（节选）　民用建筑节能应当坚持节约资源、安全环保、经济合理、技术可行、因地制宜的原则。
并列原则核对
-/
def check_f571ba7bf12b_5 : Rule := ⟨.principles, "民用建筑节能", "坚持", "节约资源", ["安全环保", "经济合理", "技术可行", "因地制宜"]⟩
theorem rule_f571ba7bf12b_5 (e : Evidence) :
    review check_f571ba7bf12b_5 e = .unmet ↔ gap check_f571ba7bf12b_5 e :=
  gap_iff check_f571ba7bf12b_5 e
example : tests check_f571ba7bf12b_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第四条（节选）　浮山和太平山公园的保护管理，应当坚持保护优先、科学规划、统一管理、永续利用的原则。
并列原则核对
-/
def check_a10912f5ae98_4 : Rule := ⟨.principles, "浮山和太平山公园的保护管理，", "坚持", "保护优先", ["科学规划", "统一管理", "永续利用"]⟩
theorem rule_a10912f5ae98_4 (e : Evidence) :
    review check_a10912f5ae98_4 e = .unmet ↔ gap check_a10912f5ae98_4 e :=
  gap_iff check_a10912f5ae98_4 e
example : tests check_a10912f5ae98_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第四条（节选）　海岸带的保护与利用，应当遵循生态优先、严格保护、陆海统筹、统一规划、集约利用、军民融合的原则。
并列原则核对
-/
def check_c4af96de9cfd_4 : Rule := ⟨.principles, "海岸带的保护与利用，", "遵循", "生态优先", ["严格保护", "陆海统筹", "统一规划", "集约利用", "军民融合"]⟩
theorem rule_c4af96de9cfd_4 (e : Evidence) :
    review check_c4af96de9cfd_4 e = .unmet ↔ gap check_c4af96de9cfd_4 e :=
  gap_iff check_c4af96de9cfd_4 e
example : tests check_c4af96de9cfd_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第三十条（节选）　任何单位和个人在海岸带范围内从事生产经营活动，应当符合有关环境保护法律、法规的规定，
规定要求核对
-/
def check_c4af96de9cfd_30 : Rule := ⟨.provisions, "任何单位和个人在海岸带范围内从事生产经营活动，", "符合", "有关环境保护法律、法规的规定", []⟩
theorem rule_c4af96de9cfd_30 (e : Evidence) :
    review check_c4af96de9cfd_30 e = .unmet ↔ gap check_c4af96de9cfd_30 e :=
  gap_iff check_c4af96de9cfd_30 e
example : tests check_c4af96de9cfd_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第二十八条（节选）　进入市场销售的水产品，应当符合国家规定的水产品质量安全标准。
标准规范核对
-/
def check_0072a0012f50_28 : Rule := ⟨.technical, "进入市场销售的水产品，", "符合", "国家规定的水产品质量安全标准", []⟩
theorem rule_0072a0012f50_28 (e : Evidence) :
    review check_0072a0012f50_28 e = .unmet ↔ gap check_0072a0012f50_28 e :=
  gap_iff check_0072a0012f50_28 e
example : tests check_0072a0012f50_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第三条（节选）　海洋牧场的发展应当遵循生态优先、科学规划、有序开发、协同管理的原则。
并列原则核对
-/
def check_639bd327ba7c_3 : Rule := ⟨.principles, "海洋牧场的发展", "遵循", "生态优先", ["科学规划", "有序开发", "协同管理"]⟩
theorem rule_639bd327ba7c_3 (e : Evidence) :
    review check_639bd327ba7c_3 e = .unmet ↔ gap check_639bd327ba7c_3 e :=
  gap_iff check_639bd327ba7c_3 e
example : tests check_639bd327ba7c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第三条（节选）　发展海洋经济，应当遵循陆海统筹、创新驱动、高效协同、绿色发展、人海和谐、开放合作的原则。
并列原则核对
-/
def check_911482436ee2_3 : Rule := ⟨.principles, "发展海洋经济，", "遵循", "陆海统筹", ["创新驱动", "高效协同", "绿色发展", "人海和谐", "开放合作"]⟩
theorem rule_911482436ee2_3 (e : Evidence) :
    review check_911482436ee2_3 e = .unmet ↔ gap check_911482436ee2_3 e :=
  gap_iff check_911482436ee2_3 e
example : tests check_911482436ee2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第二十二条（节选）　批发、零售畜禽产品的，应当符合有关食品卫生法律、法规的规定，
规定要求核对
-/
def check_9e90c60df0fb_22 : Rule := ⟨.provisions, "批发、零售畜禽产品的，", "符合", "有关食品卫生法律、法规的规定", []⟩
theorem rule_9e90c60df0fb_22 (e : Evidence) :
    review check_9e90c60df0fb_22 e = .unmet ↔ gap check_9e90c60df0fb_22 e :=
  gap_iff check_9e90c60df0fb_22 e
example : tests check_9e90c60df0fb_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第二十三条（节选）　轨道交通票价实行政府定价，票价的制定和调整应当遵循公益性、公平性和可持续性的原则，
并列原则核对
-/
def check_b80a31a8a63a_23 : Rule := ⟨.principles, "轨道交通票价实行政府定价，票价的制定和调整", "遵循", "公益性", ["公平性和可持续性"]⟩
theorem rule_b80a31a8a63a_23 (e : Evidence) :
    review check_b80a31a8a63a_23 e = .unmet ↔ gap check_b80a31a8a63a_23 e :=
  gap_iff check_b80a31a8a63a_23 e
example : tests check_b80a31a8a63a_23 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第四条（节选）　违法建设治理应当坚持源头防控、属地负责、部门协同、分类处置的原则。
并列原则核对
-/
def check_c24146af72c0_4 : Rule := ⟨.principles, "违法建设治理", "坚持", "源头防控", ["属地负责", "部门协同", "分类处置"]⟩
theorem rule_c24146af72c0_4 (e : Evidence) :
    review check_c24146af72c0_4 e = .unmet ↔ gap check_c24146af72c0_4 e :=
  gap_iff check_c24146af72c0_4 e
example : tests check_c24146af72c0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第二条（节选）　凡在本市行政区域内举行集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》、《山东省实施〈中华人民共和国集会游行示威法〉办法》和本规定。
规定要求核对
-/
def check_17611a428358_2 : Rule := ⟨.provisions, "凡在本市行政区域内举行集会、游行、示威，", "遵守", "《中华人民共和国集会游行示威法》、《山东省实施〈中华人民共和国集会游行示威法〉办法》和本规定", []⟩
theorem rule_17611a428358_2 (e : Evidence) :
    review check_17611a428358_2 e = .unmet ↔ gap check_17611a428358_2 e :=
  gap_iff check_17611a428358_2 e
example : tests check_17611a428358_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第三条（节选）　预算绩效管理应当坚持科学规范、分级分类、公开透明的原则，
并列原则核对
-/
def check_a4cb8e30f921_3 : Rule := ⟨.principles, "预算绩效管理", "坚持", "科学规范", ["分级分类", "公开透明"]⟩
theorem rule_a4cb8e30f921_3 (e : Evidence) :
    review check_a4cb8e30f921_3 e = .unmet ↔ gap check_a4cb8e30f921_3 e :=
  gap_iff check_a4cb8e30f921_3 e
example : tests check_a4cb8e30f921_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第二十五条（节选）　利用地下水作为饮用水水源的，应当遵守法律、法规有关地下水资源保护和开采的规定，
规定要求核对
-/
def check_018cd44129b4_25 : Rule := ⟨.provisions, "利用地下水作为饮用水水源的，", "遵守", "法律、法规有关地下水资源保护和开采的规定", []⟩
theorem rule_018cd44129b4_25 (e : Evidence) :
    review check_018cd44129b4_25 e = .unmet ↔ gap check_018cd44129b4_25 e :=
  gap_iff check_018cd44129b4_25 e
example : tests check_018cd44129b4_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
