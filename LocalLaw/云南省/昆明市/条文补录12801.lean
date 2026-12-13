import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第七条（节选）　中小学、幼儿园场地校舍不得低于下列标准规划设置：（一）每0.5万人口区域内，设9个班规模的幼儿园，每增加600人，增设一个班的建设规模；（二）每1万人口区域内，设18个班规模的完全小学，每增加600人，增设一个班的建设规模；（三）每2万人口区域内，设18个班规模的初级中学，每增加1100人，增设一个班的建设规模；（四）在居住人口密集区每4万人口设30个班规模的高中阶段学校，每增加1300人，增设一个班的建设规模；其他地区高中阶段学校的设置根据实际需要确定。
列举禁令的行为命中
-/
def check_2bcc2f292a39_7 : Rule :=
  ⟨"中小学、幼儿园场地校舍不得低于下列标准规划设置：", .prohibited, ["每0.5万人口区域内，设9个班规模的幼儿园，每增加600人，增设一个班的建设规模", "每1万人口区域内，设18个班规模的完全小学，每增加600人，增设一个班的建设规模", "每2万人口区域内，设18个班规模的初级中学，每增加1100人，增设一个班的建设规模", "在居住人口密集区每4万人口设30个班规模的高中阶段学校，每增加1300人，增设一个班的建设规模；其他地区高中阶段学校的设置根据实际需要确定"]⟩
theorem rule_2bcc2f292a39_7 (e : Evidence) :
    confirmed check_2bcc2f292a39_7 e = true ↔ e.sameCase = true ∧ e.common check_2bcc2f292a39_7.head = .yes ∧
      (∃ s ∈ check_2bcc2f292a39_7.items, matched check_2bcc2f292a39_7 e s = true) ∧
      (requiresAll check_2bcc2f292a39_7.mode = true → ∀ s ∈ check_2bcc2f292a39_7.items, accounted check_2bcc2f292a39_7 e s = true) :=
  confirmed_iff check_2bcc2f292a39_7 e
set_option maxRecDepth 4096 in
example : tests check_2bcc2f292a39_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第九条（节选）　城市管理行政管理部门的职责：（一）查处因养犬破坏城市市容和环境卫生的行为；（二）收容被遗弃和无主的犬只。
职责清单中适用项目的记录
-/
def check_989a2c6474d8_9 : Rule :=
  ⟨"城市管理行政管理部门的职责：", .role, ["查处因养犬破坏城市市容和环境卫生的行为", "收容被遗弃和无主的犬只"]⟩
theorem rule_989a2c6474d8_9 (e : Evidence) :
    confirmed check_989a2c6474d8_9 e = true ↔ e.sameCase = true ∧ e.common check_989a2c6474d8_9.head = .yes ∧
      (∃ s ∈ check_989a2c6474d8_9.items, matched check_989a2c6474d8_9 e s = true) ∧
      (requiresAll check_989a2c6474d8_9.mode = true → ∀ s ∈ check_989a2c6474d8_9.items, accounted check_989a2c6474d8_9 e s = true) :=
  confirmed_iff check_989a2c6474d8_9 e
set_option maxRecDepth 4096 in
example : tests check_989a2c6474d8_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第十二条（节选）　具备下列情形之一的，按照程序批准公布为市级保护对象：（一）能够体现其历史发展过程或者某一发展时期风貌的城区；（二）保存比较完整、内涵较为丰富、特色明显，体现当地民族传统风貌特征的村镇；（三）保留遗存较为丰富，能够反映一定历史时期传统风貌或者民族、地方特色，并具有一定规模的地段；（四）反映历史风貌和地方特色，未公布为文物保护单位，未登记为不可移动文物，但是具有一定保护价值的建（构）筑物；（五）体现地方自然山水格局、凸显历史文化名城内涵的山水环境；（六）与历史城镇村聚落密切相关，或者历史上长期作为城镇村生活、主要贸易、交通通道等，对城镇村格局的形成和发展具有重要意义的线路；（七）反映历史风貌和地方特色的古井、围墙、石阶、铺地等环境要素；（八）其他需要申报为保护对象的。
择一事由的触发
-/
def check_1fb030bb8a9d_12 : Rule :=
  ⟨"具备下列情形之一的，按照程序批准公布为市级保护对象：", .reason, ["能够体现其历史发展过程或者某一发展时期风貌的城区", "保存比较完整、内涵较为丰富、特色明显，体现当地民族传统风貌特征的村镇", "保留遗存较为丰富，能够反映一定历史时期传统风貌或者民族、地方特色，并具有一定规模的地段", "反映历史风貌和地方特色，未公布为文物保护单位，未登记为不可移动文物，但是具有一定保护价值的建（构）筑物", "体现地方自然山水格局、凸显历史文化名城内涵的山水环境", "与历史城镇村聚落密切相关，或者历史上长期作为城镇村生活、主要贸易、交通通道等，对城镇村格局的形成和发展具有重要意义的线路", "反映历史风貌和地方特色的古井、围墙、石阶、铺地等环境要素", "其他需要申报为保护对象的"]⟩
theorem rule_1fb030bb8a9d_12 (e : Evidence) :
    confirmed check_1fb030bb8a9d_12 e = true ↔ e.sameCase = true ∧ e.common check_1fb030bb8a9d_12.head = .yes ∧
      (∃ s ∈ check_1fb030bb8a9d_12.items, matched check_1fb030bb8a9d_12 e s = true) ∧
      (requiresAll check_1fb030bb8a9d_12.mode = true → ∀ s ∈ check_1fb030bb8a9d_12.items, accounted check_1fb030bb8a9d_12 e s = true) :=
  confirmed_iff check_1fb030bb8a9d_12 e
set_option maxRecDepth 4096 in
example : tests check_1fb030bb8a9d_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第三十九条（节选）　城市轨道交通控制保护区范围如下：（一）地下车站和隧道结构外边线外侧50米内；（二）地面车站和地面线路、高架车站和高架线路结构外边线外侧30米内；（三）出入口、通风亭、冷却塔、主变电所、残疾人直升电梯等建(构)筑物外边线和基地用地范围外侧10米内；（四）通过江河、湖泊等水域的隧道结构外边线外侧100米内。
列举事项的分项归属
-/
def check_9fe057337e06_39 : Rule :=
  ⟨"城市轨道交通控制保护区范围如下：", .candidate, ["地下车站和隧道结构外边线外侧50米内", "地面车站和地面线路、高架车站和高架线路结构外边线外侧30米内", "出入口、通风亭、冷却塔、主变电所、残疾人直升电梯等建(构)筑物外边线和基地用地范围外侧10米内", "通过江河、湖泊等水域的隧道结构外边线外侧100米内"]⟩
theorem rule_9fe057337e06_39 (e : Evidence) :
    confirmed check_9fe057337e06_39 e = true ↔ e.sameCase = true ∧ e.common check_9fe057337e06_39.head = .yes ∧
      (∃ s ∈ check_9fe057337e06_39.items, matched check_9fe057337e06_39 e s = true) ∧
      (requiresAll check_9fe057337e06_39.mode = true → ∀ s ∈ check_9fe057337e06_39.items, accounted check_9fe057337e06_39 e s = true) :=
  confirmed_iff check_9fe057337e06_39 e
set_option maxRecDepth 4096 in
example : tests check_9fe057337e06_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第四十条（节选）　城市轨道交通控制保护区范围内设立的特别保护区范围如下：（一）地下车站和隧道结构外边线外侧5米内；（二）地面车站和地面线路、高架车站和高架线路结构外边线外侧3米内；（三）出入口、通风亭、冷却塔、主变电所、残疾人直升电梯等建（构）筑物结构外边线和基地用地范围外侧5米内；（四）通过江河、湖泊等水域的隧道结构外边线外侧50米内。
列举事项的分项归属
-/
def check_9fe057337e06_40 : Rule :=
  ⟨"城市轨道交通控制保护区范围内设立的特别保护区范围如下：", .candidate, ["地下车站和隧道结构外边线外侧5米内", "地面车站和地面线路、高架车站和高架线路结构外边线外侧3米内", "出入口、通风亭、冷却塔、主变电所、残疾人直升电梯等建（构）筑物结构外边线和基地用地范围外侧5米内", "通过江河、湖泊等水域的隧道结构外边线外侧50米内"]⟩
theorem rule_9fe057337e06_40 (e : Evidence) :
    confirmed check_9fe057337e06_40 e = true ↔ e.sameCase = true ∧ e.common check_9fe057337e06_40.head = .yes ∧
      (∃ s ∈ check_9fe057337e06_40.items, matched check_9fe057337e06_40 e s = true) ∧
      (requiresAll check_9fe057337e06_40.mode = true → ∀ s ∈ check_9fe057337e06_40.items, accounted check_9fe057337e06_40 e s = true) :=
  confirmed_iff check_9fe057337e06_40 e
set_option maxRecDepth 4096 in
example : tests check_9fe057337e06_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第九条（节选）　工会履行劳动法律监督的职责：（一）宣传劳动法律、法规、规章和政策；（二）监督用人单位执行劳动法律、法规；（三）对用人单位违反劳动法律、法规的情况组织调查并提出改正意见；（四）对用人单位违反劳动法律、法规拒不改正的，建议有关行政管理部门依法查处；（五）其他法律、法规规定的监督职责。
职责清单中适用项目的记录
-/
def check_34dc228e38ec_9 : Rule :=
  ⟨"工会履行劳动法律监督的职责：", .role, ["宣传劳动法律、法规、规章和政策", "监督用人单位执行劳动法律、法规", "对用人单位违反劳动法律、法规的情况组织调查并提出改正意见", "对用人单位违反劳动法律、法规拒不改正的，建议有关行政管理部门依法查处", "其他法律、法规规定的监督职责"]⟩
theorem rule_34dc228e38ec_9 (e : Evidence) :
    confirmed check_34dc228e38ec_9 e = true ↔ e.sameCase = true ∧ e.common check_34dc228e38ec_9.head = .yes ∧
      (∃ s ∈ check_34dc228e38ec_9.items, matched check_34dc228e38ec_9 e s = true) ∧
      (requiresAll check_34dc228e38ec_9.mode = true → ∀ s ∈ check_34dc228e38ec_9.items, accounted check_34dc228e38ec_9 e s = true) :=
  confirmed_iff check_34dc228e38ec_9 e
set_option maxRecDepth 4096 in
example : tests check_34dc228e38ec_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第八条（节选）　受相关行政管理部门委托，流动人口服务管理中心（站）负责下列事项：（一）采集流动人口基本信息，并向相关部门提供相关数据；（二）采集出租房管理信息；（三）进行居住登记，发放《云南省居住证》；（四）负责对辖区内流动人口的日常服务和管理、出租房管理工作，落实各项管理措施；（五）乡（镇）人民政府和街道办事处委托的其他事项。
列举事项的分项归属
-/
def check_3ea0235e0099_8 : Rule :=
  ⟨"受相关行政管理部门委托，流动人口服务管理中心（站）负责下列事项：", .candidate, ["采集流动人口基本信息，并向相关部门提供相关数据", "采集出租房管理信息", "进行居住登记，发放《云南省居住证》", "负责对辖区内流动人口的日常服务和管理、出租房管理工作，落实各项管理措施", "乡（镇）人民政府和街道办事处委托的其他事项"]⟩
theorem rule_3ea0235e0099_8 (e : Evidence) :
    confirmed check_3ea0235e0099_8 e = true ↔ e.sameCase = true ∧ e.common check_3ea0235e0099_8.head = .yes ∧
      (∃ s ∈ check_3ea0235e0099_8.items, matched check_3ea0235e0099_8 e s = true) ∧
      (requiresAll check_3ea0235e0099_8.mode = true → ∀ s ∈ check_3ea0235e0099_8.items, accounted check_3ea0235e0099_8 e s = true) :=
  confirmed_iff check_3ea0235e0099_8 e
set_option maxRecDepth 4096 in
example : tests check_3ea0235e0099_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第二十四条（节选）　物业管理区域内的下列配套设施设备和相关场所属于业主共有：（一）物业服务用房、门卫房、值班室、共用设施设备使用的房屋；（二）共用的架空层、走廊、楼梯间、电梯间；（三）物业管理区域内除城镇公共道路以外的其他道路，除城镇公共绿地或者明示属于个人以外的其他绿地；（四）建设单位以商品房买卖合同或者其他书面形式承诺归业主共有的房屋和设施设备；（五）其他不属于业主专有部分，也不属于市政公用部分或者其他权利人所有的场所及设施；（六）法律、法规规定的其他共有部分。
列举事项的分项归属
-/
def check_d9b6de488bcc_24 : Rule :=
  ⟨"物业管理区域内的下列配套设施设备和相关场所属于业主共有：", .candidate, ["物业服务用房、门卫房、值班室、共用设施设备使用的房屋", "共用的架空层、走廊、楼梯间、电梯间", "物业管理区域内除城镇公共道路以外的其他道路，除城镇公共绿地或者明示属于个人以外的其他绿地", "建设单位以商品房买卖合同或者其他书面形式承诺归业主共有的房屋和设施设备", "其他不属于业主专有部分，也不属于市政公用部分或者其他权利人所有的场所及设施", "法律、法规规定的其他共有部分"]⟩
theorem rule_d9b6de488bcc_24 (e : Evidence) :
    confirmed check_d9b6de488bcc_24 e = true ↔ e.sameCase = true ∧ e.common check_d9b6de488bcc_24.head = .yes ∧
      (∃ s ∈ check_d9b6de488bcc_24.items, matched check_d9b6de488bcc_24 e s = true) ∧
      (requiresAll check_d9b6de488bcc_24.mode = true → ∀ s ∈ check_d9b6de488bcc_24.items, accounted check_d9b6de488bcc_24 e s = true) :=
  confirmed_iff check_d9b6de488bcc_24 e
set_option maxRecDepth 4096 in
example : tests check_d9b6de488bcc_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
