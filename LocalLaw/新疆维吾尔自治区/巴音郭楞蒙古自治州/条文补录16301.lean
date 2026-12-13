import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第二十二条（节选）　库尔勒香梨种植过程中禁止下列行为：（一）生产或者使用劣质种苗；（二）未按照农药的标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项、安全间隔期和休药期使用农药；
按引导语核对前两项禁止事项
-/
def check_4649d597b744_22 : Rule :=
  ⟨"库尔勒香梨种植过程中禁止下列行为", .ban, "生产或者使用劣质种苗", "未按照农药的标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项、安全间隔期和休药期使用农药"⟩
theorem rule_4649d597b744_22 (e : Evidence) (i : Position) :
    review check_4649d597b744_22 e i = .prohibited ↔
    e.applies check_4649d597b744_22 i (words check_4649d597b744_22 i) = .yes ∧
    e.fact check_4649d597b744_22 i (words check_4649d597b744_22 i) = .yes :=
  positive_iff check_4649d597b744_22 e i
example : tests check_4649d597b744_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第二十一条（节选）　自治州、县（市）人民政府应当加强对楼兰、东归、军垦、马兰、石油等文化的保护传承和利用，通过下列方式推动文化和旅游深度融合：（一）以楼兰故城、西域都护府遗址群、米兰古城、孔雀河烽燧群、七个星佛寺遗址等为重点，加强对故（古）城、古道、驿站、烽燧等历史文化遗迹的保护与开发，利用已开放的遗址遗迹、博物馆和展览馆，开发历史文化主题旅游线路和产品，打造具有影响力的历史文化旅游品牌；（二）传承东归文化，持续打造大型实景剧《东归·印象》等文化演绎产品，依托满汗王府、避暑王府、黄庙古建筑群开展主题展览、民俗活动等，弘扬东归爱国主义精神；
按引导语核对前两项的归属
-/
def check_8d5572ddccb9_21 : Rule :=
  ⟨"自治州、县（市）人民政府应当加强对楼兰、东归、军垦、马兰、石油等文化的保护传承和利用，通过下列方式推动文化和旅游深度融合", .member, "以楼兰故城、西域都护府遗址群、米兰古城、孔雀河烽燧群、七个星佛寺遗址等为重点，加强对故（古）城、古道、驿站、烽燧等历史文化遗迹的保护与开发，利用已开放的遗址遗迹、博物馆和展览馆，开发历史文化主题旅游线路和产品，打造具有影响力的历史文化旅游品牌", "传承东归文化，持续打造大型实景剧《东归·印象》等文化演绎产品，依托满汗王府、避暑王府、黄庙古建筑群开展主题展览、民俗活动等，弘扬东归爱国主义精神"⟩
theorem rule_8d5572ddccb9_21 (e : Evidence) (i : Position) :
    review check_8d5572ddccb9_21 e i = .listed ↔
    e.applies check_8d5572ddccb9_21 i (words check_8d5572ddccb9_21 i) = .yes ∧
    e.fact check_8d5572ddccb9_21 i (words check_8d5572ddccb9_21 i) = .yes :=
  positive_iff check_8d5572ddccb9_21 e i
example : tests check_8d5572ddccb9_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第十七条（节选）　燃气经营者应当遵守下列规定：（一）建立并落实企业安全管理制度；（二）制定安全用气规则，向用户发放安全用气手册，提供安全咨询服务；
按引导语核对前两项义务
-/
def check_c0fb7ef6d5ce_17 : Rule :=
  ⟨"燃气经营者应当遵守下列规定", .must, "建立并落实企业安全管理制度", "制定安全用气规则，向用户发放安全用气手册，提供安全咨询服务"⟩
theorem rule_c0fb7ef6d5ce_17 (e : Evidence) (i : Position) :
    review check_c0fb7ef6d5ce_17 e i = .fulfilled ↔
    e.applies check_c0fb7ef6d5ce_17 i (words check_c0fb7ef6d5ce_17 i) = .yes ∧
    e.fact check_c0fb7ef6d5ce_17 i (words check_c0fb7ef6d5ce_17 i) = .yes :=
  positive_iff check_c0fb7ef6d5ce_17 e i
example : tests check_c0fb7ef6d5ce_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第十条（节选）　业主、物业使用人应当遵守法律法规和管理规约，不得有下列行为：（一）损坏或者擅自改变房屋承重结构、主体结构和门窗位置，超荷载存放物品；（二）将没有防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的厨房、卧室、起居室、书房的上方；
按引导语核对前两项的归属
-/
def check_7544b42e8e33_10 : Rule :=
  ⟨"业主、物业使用人应当遵守法律法规和管理规约，不得有下列行为", .member, "损坏或者擅自改变房屋承重结构、主体结构和门窗位置，超荷载存放物品", "将没有防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的厨房、卧室、起居室、书房的上方"⟩
theorem rule_7544b42e8e33_10 (e : Evidence) (i : Position) :
    review check_7544b42e8e33_10 e i = .listed ↔
    e.applies check_7544b42e8e33_10 i (words check_7544b42e8e33_10 i) = .yes ∧
    e.fact check_7544b42e8e33_10 i (words check_7544b42e8e33_10 i) = .yes :=
  positive_iff check_7544b42e8e33_10 e i
example : tests check_7544b42e8e33_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第十二条（节选）　物业服务企业在物业服务活动中的权利义务：（一）按照物业服务合同、国家和自治区有关物业服务的规范提供物业服务；（二）根据物业服务合同约定收取物业服务费用；
按引导语核对前两项的归属
-/
def check_7544b42e8e33_12 : Rule :=
  ⟨"物业服务企业在物业服务活动中的权利义务", .member, "按照物业服务合同、国家和自治区有关物业服务的规范提供物业服务", "根据物业服务合同约定收取物业服务费用"⟩
theorem rule_7544b42e8e33_12 (e : Evidence) (i : Position) :
    review check_7544b42e8e33_12 e i = .listed ↔
    e.applies check_7544b42e8e33_12 i (words check_7544b42e8e33_12 i) = .yes ∧
    e.fact check_7544b42e8e33_12 i (words check_7544b42e8e33_12 i) = .yes :=
  positive_iff check_7544b42e8e33_12 e i
example : tests check_7544b42e8e33_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第十六条（节选）　物业服务企业不得在物业服务活动中有下列行为：（一）擅自改变架空层、设备层等物业共用部位、共用设施设备规划用途；（二）擅自允许他人利用共用部位、共用设施设备进行广告、宣传、经营，私自在任何部位搭设房屋、建筑和信号塔等活动；
按引导语核对前两项禁止事项
-/
def check_7544b42e8e33_16 : Rule :=
  ⟨"物业服务企业不得在物业服务活动中有下列行为", .ban, "擅自改变架空层、设备层等物业共用部位、共用设施设备规划用途", "擅自允许他人利用共用部位、共用设施设备进行广告、宣传、经营，私自在任何部位搭设房屋、建筑和信号塔等活动"⟩
theorem rule_7544b42e8e33_16 (e : Evidence) (i : Position) :
    review check_7544b42e8e33_16 e i = .prohibited ↔
    e.applies check_7544b42e8e33_16 i (words check_7544b42e8e33_16 i) = .yes ∧
    e.fact check_7544b42e8e33_16 i (words check_7544b42e8e33_16 i) = .yes :=
  positive_iff check_7544b42e8e33_16 e i
example : tests check_7544b42e8e33_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第二十条（节选）　物业服务应当签订物业服务合同，物业服务合同应当包括下列内容：（一）物业现状；（二）委托方和受托方的权利义务；
按引导语核对前两项义务
-/
def check_7544b42e8e33_20 : Rule :=
  ⟨"物业服务应当签订物业服务合同，物业服务合同应当包括下列内容", .must, "物业现状", "委托方和受托方的权利义务"⟩
theorem rule_7544b42e8e33_20 (e : Evidence) (i : Position) :
    review check_7544b42e8e33_20 e i = .fulfilled ↔
    e.applies check_7544b42e8e33_20 i (words check_7544b42e8e33_20 i) = .yes ∧
    e.fact check_7544b42e8e33_20 i (words check_7544b42e8e33_20 i) = .yes :=
  positive_iff check_7544b42e8e33_20 e i
example : tests check_7544b42e8e33_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第十八条（节选）　在红枣种植过程中禁止下列行为：（一）未按照农药的标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项、安全间隔期和休药期使用农药；（二）使用禁用的农药；
按引导语核对前两项禁止事项
-/
def check_81d2a4ff27d0_18 : Rule :=
  ⟨"在红枣种植过程中禁止下列行为", .ban, "未按照农药的标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项、安全间隔期和休药期使用农药", "使用禁用的农药"⟩
theorem rule_81d2a4ff27d0_18 (e : Evidence) (i : Position) :
    review check_81d2a4ff27d0_18 e i = .prohibited ↔
    e.applies check_81d2a4ff27d0_18 i (words check_81d2a4ff27d0_18 i) = .yes ∧
    e.fact check_81d2a4ff27d0_18 i (words check_81d2a4ff27d0_18 i) = .yes :=
  positive_iff check_81d2a4ff27d0_18 e i
example : tests check_81d2a4ff27d0_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第二十三条（节选）　养犬人携带犬只外出时应当遵守下列规定：（一）不得由未成年人单独携带犬只；（二）为犬只佩戴犬牌和嘴套；
按引导语核对前两项的归属
-/
def check_abde26052107_23 : Rule :=
  ⟨"养犬人携带犬只外出时应当遵守下列规定", .member, "不得由未成年人单独携带犬只", "为犬只佩戴犬牌和嘴套"⟩
theorem rule_abde26052107_23 (e : Evidence) (i : Position) :
    review check_abde26052107_23 e i = .listed ↔
    e.applies check_abde26052107_23 i (words check_abde26052107_23 i) = .yes ∧
    e.fact check_abde26052107_23 i (words check_abde26052107_23 i) = .yes :=
  positive_iff check_abde26052107_23 e i
example : tests check_abde26052107_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第二十四条（节选）　除导盲犬、扶助犬外，禁止养犬人携带犬只进入下列单位和场所：（一）机关、团体、企事业单位的办公场所、学校、幼儿园及其他少年儿童活动场所；（二）除动物诊疗机构外的医院诊疗区、诊所等医疗场所；
按引导语核对前两项的归属
-/
def check_abde26052107_24 : Rule :=
  ⟨"除导盲犬、扶助犬外，禁止养犬人携带犬只进入下列单位和场所", .member, "机关、团体、企事业单位的办公场所、学校、幼儿园及其他少年儿童活动场所", "除动物诊疗机构外的医院诊疗区、诊所等医疗场所"⟩
theorem rule_abde26052107_24 (e : Evidence) (i : Position) :
    review check_abde26052107_24 e i = .listed ↔
    e.applies check_abde26052107_24 i (words check_abde26052107_24 i) = .yes ∧
    e.fact check_abde26052107_24 i (words check_abde26052107_24 i) = .yes :=
  positive_iff check_abde26052107_24 e i
example : tests check_abde26052107_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第三十五条（节选）　违反本条例，有下列行为之一的，依照有关法律、法规予以处罚；构成犯罪的，依法追究刑事责任：（一）拒不执行取水许可和有偿使用制度的；（二）破坏流域内野生动植物主要生息繁衍场所的；
按引导语核对前两项的归属
-/
def check_573fad5025a7_35 : Rule :=
  ⟨"违反本条例，有下列行为之一的，依照有关法律、法规予以处罚；构成犯罪的，依法追究刑事责任", .member, "拒不执行取水许可和有偿使用制度的", "破坏流域内野生动植物主要生息繁衍场所的"⟩
theorem rule_573fad5025a7_35 (e : Evidence) (i : Position) :
    review check_573fad5025a7_35 e i = .listed ↔
    e.applies check_573fad5025a7_35 i (words check_573fad5025a7_35 i) = .yes ∧
    e.fact check_573fad5025a7_35 i (words check_573fad5025a7_35 i) = .yes :=
  positive_iff check_573fad5025a7_35 e i
example : tests check_573fad5025a7_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
