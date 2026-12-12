import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第二十一条（节选）　东西山绿化单位和个人在其合法的经营范围内依法享有下列权益：（一）各项林业税收优惠政策；（二）国家有关重点林业建设工程的优惠政策；（三）市、有关区（县）人民政府及有关部门根据有关规定给予的合理补偿。
逐项权利核对
-/
def check_12753e8c963d_21 : Rule := ⟨.right, "东西山绿化单位和个人在其合法的经营范围内依法享有下列权益：", ["各项林业税收优惠政策", "国家有关重点林业建设工程的优惠政策", "市、有关区（县）人民政府及有关部门根据有关规定给予的合理补偿"]⟩
theorem rule_12753e8c963d_21 (e : Evidence) (k : Nat) (s : String) (h : check_12753e8c963d_21.items[k]? = some s) :
    (review check_12753e8c963d_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_12753e8c963d_21 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_12753e8c963d_21 e k s h, applicable check_12753e8c963d_21 e k s h⟩
example : probes check_12753e8c963d_21 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第二十五条（节选）　禁止在东西山绿化范围内进行下列活动：（一）毁林开垦、砍柴、放牧、采种、挖苗、挖根、采松针以及其他毁林行为；（二）在林地倾倒、堆放垃圾，储煤，上坟烧纸，埋设新坟；（三）在林地内非法修建建（构）筑物；（四）毁坏林业基础设施；（五）其他致使山体及林木受到损毁或者形成隐患的行为和活动。
逐项禁令核对
-/
def check_12753e8c963d_25 : Rule := ⟨.prohibition, "禁止在东西山绿化范围内进行下列活动：", ["毁林开垦、砍柴、放牧、采种、挖苗、挖根、采松针以及其他毁林行为", "在林地倾倒、堆放垃圾，储煤，上坟烧纸，埋设新坟", "在林地内非法修建建（构）筑物", "毁坏林业基础设施", "其他致使山体及林木受到损毁或者形成隐患的行为和活动"]⟩
theorem rule_12753e8c963d_25 (e : Evidence) (k : Nat) (s : String) (h : check_12753e8c963d_25.items[k]? = some s) :
    (review check_12753e8c963d_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_12753e8c963d_25 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_12753e8c963d_25 e k s h, applicable check_12753e8c963d_25 e k s h⟩
example : probes check_12753e8c963d_25 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第十二条（节选）　申请养犬登记的单位，应当符合下列条件:（一）能够独立承担法律责任;（二）有看护、展览、表演等合理用途;（三）有健全的养犬管理制度;（四）有专人管养犬只;（五）有犬笼、犬舍、围墙等圈养设施；（六）法律法规规定的其他条件。
逐项履行核对
-/
def check_8d9d6755b5dc_12 : Rule := ⟨.duty, "申请养犬登记的单位，应当符合下列条件:", ["能够独立承担法律责任", "有看护、展览、表演等合理用途", "有健全的养犬管理制度", "有专人管养犬只", "有犬笼、犬舍、围墙等圈养设施", "法律法规规定的其他条件"]⟩
theorem rule_8d9d6755b5dc_12 (e : Evidence) (k : Nat) (s : String) (h : check_8d9d6755b5dc_12.items[k]? = some s) :
    (review check_8d9d6755b5dc_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8d9d6755b5dc_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8d9d6755b5dc_12 e k s h, applicable check_8d9d6755b5dc_12 e k s h⟩
example : probes check_8d9d6755b5dc_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第十三条（节选）　申请养犬登记的个人，应当符合下列条件:（一）有完全民事行为能力;（二）有固定住所并独户居住。
逐项履行核对
-/
def check_8d9d6755b5dc_13 : Rule := ⟨.duty, "申请养犬登记的个人，应当符合下列条件:", ["有完全民事行为能力", "有固定住所并独户居住"]⟩
theorem rule_8d9d6755b5dc_13 (e : Evidence) (k : Nat) (s : String) (h : check_8d9d6755b5dc_13.items[k]? = some s) :
    (review check_8d9d6755b5dc_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8d9d6755b5dc_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8d9d6755b5dc_13 e k s h, applicable check_8d9d6755b5dc_13 e k s h⟩
example : probes check_8d9d6755b5dc_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第二十五条（节选）　县（市、区）农业主管部门和乡（镇）人民政府、涉农街道办事处应当为农民专业合作社的设立和发展提供下列服务：（一）指导拟定合作社章程及相关管理制度；（二）指导合作社加强会计核算和内部审计；（三）建立健全农民专业合作社生产经营信息档案；（四）维护农民专业合作社及其成员的合法权益；（五）开展农民专业合作社典型示范和推广交流活动；（六）其他有关工作。
逐项履行核对
-/
def check_e843eefbe43f_25 : Rule := ⟨.duty, "县（市、区）农业主管部门和乡（镇）人民政府、涉农街道办事处应当为农民专业合作社的设立和发展提供下列服务：", ["指导拟定合作社章程及相关管理制度", "指导合作社加强会计核算和内部审计", "建立健全农民专业合作社生产经营信息档案", "维护农民专业合作社及其成员的合法权益", "开展农民专业合作社典型示范和推广交流活动", "其他有关工作"]⟩
theorem rule_e843eefbe43f_25 (e : Evidence) (k : Nat) (s : String) (h : check_e843eefbe43f_25.items[k]? = some s) :
    (review check_e843eefbe43f_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e843eefbe43f_25 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e843eefbe43f_25 e k s h, applicable check_e843eefbe43f_25 e k s h⟩
example : probes check_e843eefbe43f_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第二十四条（节选）　禁止下列损害古树名木的行为：（一）砍伐、擅自移植;（二）擅自处理死亡古树名木；（三）掘根、剥损树皮；（四）攀树折枝，在树身上敲打、刻划钉钉、架设电线、缠绕悬挂物品或者借用树干做支撑物;（五）擅自修剪、采摘果实;（六）在古树名木保护范围内挖坑取土、焚烧、排放烟气、堆放物品、倾倒有害废物废液及融盐雪、埋设管线、搭建建（构）筑物;（七）在古树名木保护范围内硬化固化地面；（八）擅自移动或者破坏古树名木保护标志；（九）损坏古树名木相关保护设施；（十）其他损毁古树名木的行为。
逐项禁令核对
-/
def check_0b4e1c458090_24 : Rule := ⟨.prohibition, "禁止下列损害古树名木的行为：", ["砍伐、擅自移植", "擅自处理死亡古树名木", "掘根、剥损树皮", "攀树折枝，在树身上敲打、刻划钉钉、架设电线、缠绕悬挂物品或者借用树干做支撑物", "擅自修剪、采摘果实", "在古树名木保护范围内挖坑取土、焚烧、排放烟气、堆放物品、倾倒有害废物废液及融盐雪、埋设管线、搭建建（构）筑物", "在古树名木保护范围内硬化固化地面", "擅自移动或者破坏古树名木保护标志", "损坏古树名木相关保护设施", "其他损毁古树名木的行为"]⟩
theorem rule_0b4e1c458090_24 (e : Evidence) (k : Nat) (s : String) (h : check_0b4e1c458090_24.items[k]? = some s) :
    (review check_0b4e1c458090_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0b4e1c458090_24 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0b4e1c458090_24 e k s h, applicable check_0b4e1c458090_24 e k s h⟩
example : probes check_0b4e1c458090_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第三十八条（节选）　综合管廊建设、维护、管理，可以采取下列模式：（一）政府和社会资本合作模式；（二）企业投资建设和运营管理模式；（三）入廊管线单位共同组建或者与社会资本合作依法组建股份制公司模式；（四）政府指导下组成综合管廊业主委员会，公开招标选择建设和运营管理单位模式；（五）法律、法规规定的其他模式。
逐项权限核对
-/
def check_95e8e9156565_38 : Rule := ⟨.option, "综合管廊建设、维护、管理，可以采取下列模式：", ["政府和社会资本合作模式", "企业投资建设和运营管理模式", "入廊管线单位共同组建或者与社会资本合作依法组建股份制公司模式", "政府指导下组成综合管廊业主委员会，公开招标选择建设和运营管理单位模式", "法律、法规规定的其他模式"]⟩
theorem rule_95e8e9156565_38 (e : Evidence) (k : Nat) (s : String) (h : check_95e8e9156565_38.items[k]? = some s) :
    (review check_95e8e9156565_38 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_95e8e9156565_38 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_95e8e9156565_38 e k s h, applicable check_95e8e9156565_38 e k s h⟩
example : probes check_95e8e9156565_38 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第十七条（节选）　房地产开发企业预（销）售商品房应当在售楼场所公示下列证件：（一）营业执照和资质等级证；（二）建设用地规划许可证；（三）土地使用权证；（四）建设工程规划许可证；（五）建筑工程施工许可证；（六）商品房预（销）售许可证；（七）其他。
逐项履行核对
-/
def check_e25811167d23_17 : Rule := ⟨.duty, "房地产开发企业预（销）售商品房应当在售楼场所公示下列证件：", ["营业执照和资质等级证", "建设用地规划许可证", "土地使用权证", "建设工程规划许可证", "建筑工程施工许可证", "商品房预（销）售许可证", "其他"]⟩
theorem rule_e25811167d23_17 (e : Evidence) (k : Nat) (s : String) (h : check_e25811167d23_17.items[k]? = some s) :
    (review check_e25811167d23_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e25811167d23_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e25811167d23_17 e k s h, applicable check_e25811167d23_17 e k s h⟩
example : probes check_e25811167d23_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第三十一条（节选）　任何单位和个人不得有下列影响环境卫生的行为：（一）随地吐痰、便溺，乱扔果皮、纸屑、烟蒂和塑料包装袋以及其他废弃物；（二）乱倒垃圾、粪便、污水，向生活垃圾站(桶、池)内倾倒建筑垃圾、流体废弃物、动物尸体；（三）在街道和公共场所焚烧垃圾、树枝、树叶等杂物。
逐项禁令核对
-/
def check_978e1ca95937_31 : Rule := ⟨.prohibition, "任何单位和个人不得有下列影响环境卫生的行为：", ["随地吐痰、便溺，乱扔果皮、纸屑、烟蒂和塑料包装袋以及其他废弃物", "乱倒垃圾、粪便、污水，向生活垃圾站(桶、池)内倾倒建筑垃圾、流体废弃物、动物尸体", "在街道和公共场所焚烧垃圾、树枝、树叶等杂物"]⟩
theorem rule_978e1ca95937_31 (e : Evidence) (k : Nat) (s : String) (h : check_978e1ca95937_31.items[k]? = some s) :
    (review check_978e1ca95937_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_978e1ca95937_31 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_978e1ca95937_31 e k s h, applicable check_978e1ca95937_31 e k s h⟩
example : probes check_978e1ca95937_31 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第三十二条（节选）　法律援助人员在开展法律援助工作中享有下列权利：（一）要求受援人依法履行相关义务；（二）要求有关国家机关和单位依法给予协助；（三）依法获得法律援助办案补贴；（四）法律、法规规定的其他权利。
逐项权利核对
-/
def check_7b021c09fea8_32 : Rule := ⟨.right, "法律援助人员在开展法律援助工作中享有下列权利：", ["要求受援人依法履行相关义务", "要求有关国家机关和单位依法给予协助", "依法获得法律援助办案补贴", "法律、法规规定的其他权利"]⟩
theorem rule_7b021c09fea8_32 (e : Evidence) (k : Nat) (s : String) (h : check_7b021c09fea8_32.items[k]? = some s) :
    (review check_7b021c09fea8_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7b021c09fea8_32 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_7b021c09fea8_32 e k s h, applicable check_7b021c09fea8_32 e k s h⟩
example : probes check_7b021c09fea8_32 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第三十四条（节选）　受援人享有下列权利：（一）免交法律服务费用；（二）申请缓交、减交或者免交诉讼、公证、仲裁等费用；（三）了解为其提供法律援助的进展情况；（四）要求法律援助机构更换法律援助人员；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_7b021c09fea8_34 : Rule := ⟨.right, "受援人享有下列权利：", ["免交法律服务费用", "申请缓交、减交或者免交诉讼、公证、仲裁等费用", "了解为其提供法律援助的进展情况", "要求法律援助机构更换法律援助人员", "法律、法规规定的其他权利"]⟩
theorem rule_7b021c09fea8_34 (e : Evidence) (k : Nat) (s : String) (h : check_7b021c09fea8_34.items[k]? = some s) :
    (review check_7b021c09fea8_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7b021c09fea8_34 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_7b021c09fea8_34 e k s h, applicable check_7b021c09fea8_34 e k s h⟩
example : probes check_7b021c09fea8_34 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第十七条（节选）　科技风险投资依照法律规定和合同约定可以选择下列方式退出：（一）将其持有的所投资企业的部分股权或者全部股权依法转让；（二）与所投资企业订立股权回购合同，由所投资企业依照合同回购其所持有的该企业股份；（三）所投资企业的股票上市后，通过股票市场依法转让其股份；（四）法律、法规允许的其他方式。
逐项权限核对
-/
def check_4bca7d91571b_17 : Rule := ⟨.option, "科技风险投资依照法律规定和合同约定可以选择下列方式退出：", ["将其持有的所投资企业的部分股权或者全部股权依法转让", "与所投资企业订立股权回购合同，由所投资企业依照合同回购其所持有的该企业股份", "所投资企业的股票上市后，通过股票市场依法转让其股份", "法律、法规允许的其他方式"]⟩
theorem rule_4bca7d91571b_17 (e : Evidence) (k : Nat) (s : String) (h : check_4bca7d91571b_17.items[k]? = some s) :
    (review check_4bca7d91571b_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4bca7d91571b_17 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_4bca7d91571b_17 e k s h, applicable check_4bca7d91571b_17 e k s h⟩
example : probes check_4bca7d91571b_17 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第十五条（节选）　禁止下列车辆上道路行驶：（一）不符合国家标准的电动车、燃油车以及残疾人机动轮椅车；（二）非法拼装、加装、改装的带有动力装置的二轮、三轮车；（三）带有动力装置直立驾驶的单轮、二轮平衡车；（四）法律法规规定的其他车辆。
逐项禁令核对
-/
def check_58a46af76686_15 : Rule := ⟨.prohibition, "禁止下列车辆上道路行驶：", ["不符合国家标准的电动车、燃油车以及残疾人机动轮椅车", "非法拼装、加装、改装的带有动力装置的二轮、三轮车", "带有动力装置直立驾驶的单轮、二轮平衡车", "法律法规规定的其他车辆"]⟩
theorem rule_58a46af76686_15 (e : Evidence) (k : Nat) (s : String) (h : check_58a46af76686_15.items[k]? = some s) :
    (review check_58a46af76686_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_58a46af76686_15 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_58a46af76686_15 e k s h, applicable check_58a46af76686_15 e k s h⟩
example : probes check_58a46af76686_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
