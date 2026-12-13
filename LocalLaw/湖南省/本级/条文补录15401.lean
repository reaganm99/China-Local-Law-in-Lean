import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第二十四条（节选）　下列船舶进出港口或者在港口水域航行的，应当在进出港口或者开航前二十四小时向海事管理机构申报并核定航行的航路、时间和拟采取的安全措施：（一）载运国家允许通过内河运输的危险货物的船舶；（二）载运或者拖带超重、超长、超高、超宽、半潜物体的船舶；（三）其他可能严重污染水域生态环境或者严重影响水上交通安全的船舶。
连续编号分项核对·列举事项的分项归属
-/
def check_2916068213cd_24 : Rule :=
  ⟨"下列船舶进出港口或者在港口水域航行的，应当在进出港口或者开航前二十四小时向海事管理机构申报并核定航行的航路、时间和拟采取的安全措施：", .candidate, ["载运国家允许通过内河运输的危险货物的船舶", "载运或者拖带超重、超长、超高、超宽、半潜物体的船舶", "其他可能严重污染水域生态环境或者严重影响水上交通安全的船舶"]⟩
theorem rule_2916068213cd_24 (e : Evidence) :
    confirmed check_2916068213cd_24 e = true ↔ e.sameCase = true ∧ e.common check_2916068213cd_24.head = .yes ∧
      (∃ s ∈ check_2916068213cd_24.items, matched check_2916068213cd_24 e s = true) ∧
      (requiresAll check_2916068213cd_24.mode = true → ∀ s ∈ check_2916068213cd_24.items, accounted check_2916068213cd_24 e s = true) :=
  confirmed_iff check_2916068213cd_24 e
set_option maxRecDepth 4096 in
example : tests check_2916068213cd_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第六条（节选）　下列重大事项应当提请省人大常委会审议，省人大常委会可以提出意见、建议，必要时可以作出相应的决议或者决定：（一）加强社会主义民主与法治建设的重大措施；（二）国民经济和社会发展五年规划的中期评估报告以及中长期规划的主要指标的调整方案；（三）国民经济和社会发展计划执行情况；（四）省本级预算执行和其他财政收支的审计工作报告以及审计查出问题的整改情况；（五）重点城镇建设、重大民生工程、重大建设项目等重大事项；（六）重大改革举措；（七）土地利用总体规划、自然资源开发利用总体规划、环境保护规划、省域城镇体系规划等重要规划的编制、修改和实施情况；（八）国有资产监督管理情况；（九）重大自然灾害、重大突发事件、公共安全事件的处理情况；（十）涉及民族团结、宗教事务的重大事项；（十一）法律、法规规定应当提请省人大常委会审议和省人大常委会认为需要审议的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_89b11d5aa2ba_6 : Rule :=
  ⟨"下列重大事项应当提请省人大常委会审议，省人大常委会可以提出意见、建议，必要时可以作出相应的决议或者决定：", .candidate, ["加强社会主义民主与法治建设的重大措施", "国民经济和社会发展五年规划的中期评估报告以及中长期规划的主要指标的调整方案", "国民经济和社会发展计划执行情况", "省本级预算执行和其他财政收支的审计工作报告以及审计查出问题的整改情况", "重点城镇建设、重大民生工程、重大建设项目等重大事项", "重大改革举措", "土地利用总体规划、自然资源开发利用总体规划、环境保护规划、省域城镇体系规划等重要规划的编制、修改和实施情况", "国有资产监督管理情况", "重大自然灾害、重大突发事件、公共安全事件的处理情况", "涉及民族团结、宗教事务的重大事项", "法律、法规规定应当提请省人大常委会审议和省人大常委会认为需要审议的其他重大事项"]⟩
theorem rule_89b11d5aa2ba_6 (e : Evidence) :
    confirmed check_89b11d5aa2ba_6 e = true ↔ e.sameCase = true ∧ e.common check_89b11d5aa2ba_6.head = .yes ∧
      (∃ s ∈ check_89b11d5aa2ba_6.items, matched check_89b11d5aa2ba_6 e s = true) ∧
      (requiresAll check_89b11d5aa2ba_6.mode = true → ∀ s ∈ check_89b11d5aa2ba_6.items, accounted check_89b11d5aa2ba_6 e s = true) :=
  confirmed_iff check_89b11d5aa2ba_6 e
set_option maxRecDepth 4096 in
example : tests check_89b11d5aa2ba_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第五条（节选）　县级以上人民政府有关部门按照职责做好下列工作：（一）住房和城乡建设主管部门负责本行政区域内传统村落保护传承利用的综合协调与监督管理工作；（二）自然资源部门负责本行政区域内传统村落建设用地合理需求的保障以及地质灾害的预防和治理；（三）文化和旅游部门负责本行政区域内传统村落的非物质文化遗产保护、文物安全和保护利用，指导支持适度、有序的旅游开发，推进传统村落文化和旅游融合发展；（四）农业农村部门负责本行政区域内传统村落宅基地管理、人居环境整治，推进传统村落保护传承利用和乡村振兴协调发展。
连续编号分项核对·列举事项的分项归属
-/
def check_a313fc5eb6e1_5 : Rule :=
  ⟨"县级以上人民政府有关部门按照职责做好下列工作：", .candidate, ["住房和城乡建设主管部门负责本行政区域内传统村落保护传承利用的综合协调与监督管理工作", "自然资源部门负责本行政区域内传统村落建设用地合理需求的保障以及地质灾害的预防和治理", "文化和旅游部门负责本行政区域内传统村落的非物质文化遗产保护、文物安全和保护利用，指导支持适度、有序的旅游开发，推进传统村落文化和旅游融合发展", "农业农村部门负责本行政区域内传统村落宅基地管理、人居环境整治，推进传统村落保护传承利用和乡村振兴协调发展"]⟩
theorem rule_a313fc5eb6e1_5 (e : Evidence) :
    confirmed check_a313fc5eb6e1_5 e = true ↔ e.sameCase = true ∧ e.common check_a313fc5eb6e1_5.head = .yes ∧
      (∃ s ∈ check_a313fc5eb6e1_5.items, matched check_a313fc5eb6e1_5 e s = true) ∧
      (requiresAll check_a313fc5eb6e1_5.mode = true → ∀ s ∈ check_a313fc5eb6e1_5.items, accounted check_a313fc5eb6e1_5 e s = true) :=
  confirmed_iff check_a313fc5eb6e1_5 e
set_option maxRecDepth 4096 in
example : tests check_a313fc5eb6e1_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第二十二条（节选）　禁止生产经营下列饲料、饲料添加剂：（一）国家规定停用、禁用或者淘汰的；（二）未经国务院农业行政主管部门审定公布的；（三）无生产许可证和产品批准文号、无产品质量标准、无产品质量合格证的。
连续编号分项核对·列举禁令的行为命中
-/
def check_0da9261f43f9_22 : Rule :=
  ⟨"禁止生产经营下列饲料、饲料添加剂：", .prohibited, ["国家规定停用、禁用或者淘汰的", "未经国务院农业行政主管部门审定公布的", "无生产许可证和产品批准文号、无产品质量标准、无产品质量合格证的"]⟩
theorem rule_0da9261f43f9_22 (e : Evidence) :
    confirmed check_0da9261f43f9_22 e = true ↔ e.sameCase = true ∧ e.common check_0da9261f43f9_22.head = .yes ∧
      (∃ s ∈ check_0da9261f43f9_22.items, matched check_0da9261f43f9_22 e s = true) ∧
      (requiresAll check_0da9261f43f9_22.mode = true → ∀ s ∈ check_0da9261f43f9_22.items, accounted check_0da9261f43f9_22 e s = true) :=
  confirmed_iff check_0da9261f43f9_22 e
set_option maxRecDepth 4096 in
example : tests check_0da9261f43f9_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第六条（节选）　各级人民政府应当根据农村实际情况因地制宜地推广下列可再生能源技术：(一)沼气综合利用技术和生产生活污水沼气厌氧发酵技术；(二)生物质气化、固化和液化等技术；(三)太阳能热水、采暖、干燥等技术；(四)利用地热能种植、养殖等技术；(五)微水能发电及其他利用技术；(六)风能利用技术；(七)其他可再生能源技术。
连续编号分项核对·列举事项的分项归属
-/
def check_3c4cde2b26c8_6 : Rule :=
  ⟨"各级人民政府应当根据农村实际情况因地制宜地推广下列可再生能源技术：", .candidate, ["沼气综合利用技术和生产生活污水沼气厌氧发酵技术", "生物质气化、固化和液化等技术", "太阳能热水、采暖、干燥等技术", "利用地热能种植、养殖等技术", "微水能发电及其他利用技术", "风能利用技术", "其他可再生能源技术"]⟩
theorem rule_3c4cde2b26c8_6 (e : Evidence) :
    confirmed check_3c4cde2b26c8_6 e = true ↔ e.sameCase = true ∧ e.common check_3c4cde2b26c8_6.head = .yes ∧
      (∃ s ∈ check_3c4cde2b26c8_6.items, matched check_3c4cde2b26c8_6 e s = true) ∧
      (requiresAll check_3c4cde2b26c8_6.mode = true → ∀ s ∈ check_3c4cde2b26c8_6.items, accounted check_3c4cde2b26c8_6 e s = true) :=
  confirmed_iff check_3c4cde2b26c8_6 e
set_option maxRecDepth 4096 in
example : tests check_3c4cde2b26c8_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第十八条（节选）　开发利用农村可再生能源享受下列优惠：(一)经有关主管部门认定属于国家可再生能源产业发展指导目录的项目或者属于高新技术的项目，依照国家和省人民政府的有关规定，在资金、信贷、税收、引进利用外资等方面给予扶持；(二)农户利用自留地、住宅周围空闲地建设户用沼气池，不需办理建设用地审批手续；(三)农户自用地热能，免缴矿产资源补偿费。
连续编号分项核对·列举事项的分项归属
-/
def check_3c4cde2b26c8_18 : Rule :=
  ⟨"开发利用农村可再生能源享受下列优惠：", .candidate, ["经有关主管部门认定属于国家可再生能源产业发展指导目录的项目或者属于高新技术的项目，依照国家和省人民政府的有关规定，在资金、信贷、税收、引进利用外资等方面给予扶持", "农户利用自留地、住宅周围空闲地建设户用沼气池，不需办理建设用地审批手续", "农户自用地热能，免缴矿产资源补偿费"]⟩
theorem rule_3c4cde2b26c8_18 (e : Evidence) :
    confirmed check_3c4cde2b26c8_18 e = true ↔ e.sameCase = true ∧ e.common check_3c4cde2b26c8_18.head = .yes ∧
      (∃ s ∈ check_3c4cde2b26c8_18.items, matched check_3c4cde2b26c8_18 e s = true) ∧
      (requiresAll check_3c4cde2b26c8_18.mode = true → ∀ s ∈ check_3c4cde2b26c8_18.items, accounted check_3c4cde2b26c8_18 e s = true) :=
  confirmed_iff check_3c4cde2b26c8_18 e
set_option maxRecDepth 4096 in
example : tests check_3c4cde2b26c8_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第十七条（节选）　本条例所称财政经济工作监督，是指县级以上人民代表大会常务委员会依法对下列事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况；（三）预算执行情况；（四）审查和批准国民经济和社会发展五年规划纲要、计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）地方金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
连续编号分项核对·列举事项的分项归属
-/
def check_937e2cef25da_17 : Rule :=
  ⟨"本条例所称财政经济工作监督，是指县级以上人民代表大会常务委员会依法对下列事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况", "预算执行情况", "审查和批准国民经济和社会发展五年规划纲要、计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "地方金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_937e2cef25da_17 (e : Evidence) :
    confirmed check_937e2cef25da_17 e = true ↔ e.sameCase = true ∧ e.common check_937e2cef25da_17.head = .yes ∧
      (∃ s ∈ check_937e2cef25da_17.items, matched check_937e2cef25da_17 e s = true) ∧
      (requiresAll check_937e2cef25da_17.mode = true → ∀ s ∈ check_937e2cef25da_17.items, accounted check_937e2cef25da_17 e s = true) :=
  confirmed_iff check_937e2cef25da_17 e
set_option maxRecDepth 4096 in
example : tests check_937e2cef25da_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第八条（节选）　售出的商品有下列情形之一的，经营者不承担修理、更换、退货责任：（一）明示处理品或者等外品销售的；（二）超过商品修理、更换、退货、责任期限的；（三）售后出现不可抗力造成损坏的；（四）消费者违反商品使用说明书规定，使用、维护、保管不当或者擅自拆装造成损坏的；（五）消费者不能提供购货凭证等指明经营者的。
连续编号分项核对·择一事由的触发
-/
def check_4ca434741c2d_8 : Rule :=
  ⟨"售出的商品有下列情形之一的，经营者不承担修理、更换、退货责任：", .reason, ["明示处理品或者等外品销售的", "超过商品修理、更换、退货、责任期限的", "售后出现不可抗力造成损坏的", "消费者违反商品使用说明书规定，使用、维护、保管不当或者擅自拆装造成损坏的", "消费者不能提供购货凭证等指明经营者的"]⟩
theorem rule_4ca434741c2d_8 (e : Evidence) :
    confirmed check_4ca434741c2d_8 e = true ↔ e.sameCase = true ∧ e.common check_4ca434741c2d_8.head = .yes ∧
      (∃ s ∈ check_4ca434741c2d_8.items, matched check_4ca434741c2d_8 e s = true) ∧
      (requiresAll check_4ca434741c2d_8.mode = true → ∀ s ∈ check_4ca434741c2d_8.items, accounted check_4ca434741c2d_8 e s = true) :=
  confirmed_iff check_4ca434741c2d_8 e
set_option maxRecDepth 4096 in
example : tests check_4ca434741c2d_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第九条（节选）　土地管理部门依照法律、法规的规定对下列事项进行监督检查：（一）土地利用总体规划执行情况；（二）年度建设用地计划执行情况；（三）基本农田及其他耕地面积保护和土地开发复垦的情况；（四）建设用地的审批、征用和使用情况；（五）国有土地使用权的划拨、出让、转让、出租、抵押、终止等情况；（六）土地使用权出让金、土地收益的代收代缴以及征地费、耕地开垦费等资金的收缴和使用情况；（七）土地登记发证和土地价格评估确认情况；（八）法律、法规规定应予监督检查的其他情况。
连续编号分项核对·列举事项的分项归属
-/
def check_5139f0d95453_9 : Rule :=
  ⟨"土地管理部门依照法律、法规的规定对下列事项进行监督检查：", .candidate, ["土地利用总体规划执行情况", "年度建设用地计划执行情况", "基本农田及其他耕地面积保护和土地开发复垦的情况", "建设用地的审批、征用和使用情况", "国有土地使用权的划拨、出让、转让、出租、抵押、终止等情况", "土地使用权出让金、土地收益的代收代缴以及征地费、耕地开垦费等资金的收缴和使用情况", "土地登记发证和土地价格评估确认情况", "法律、法规规定应予监督检查的其他情况"]⟩
theorem rule_5139f0d95453_9 (e : Evidence) :
    confirmed check_5139f0d95453_9 e = true ↔ e.sameCase = true ∧ e.common check_5139f0d95453_9.head = .yes ∧
      (∃ s ∈ check_5139f0d95453_9.items, matched check_5139f0d95453_9 e s = true) ∧
      (requiresAll check_5139f0d95453_9.mode = true → ∀ s ∈ check_5139f0d95453_9.items, accounted check_5139f0d95453_9 e s = true) :=
  confirmed_iff check_5139f0d95453_9 e
set_option maxRecDepth 4096 in
example : tests check_5139f0d95453_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第十五条（节选）　自治州、设区的市人民政府土地管理部门管辖本行政区域内的下列土地违法案件：（一）发生在县一级未办理法定用地手续而允许占用土地，或者超越批准权限、违反法定审批程序非法批准占用土地的；（二）同级人民政府和上级土地管理部门交办的；（三）在本行政区域内有重大影响的。
连续编号分项核对·列举事项的分项归属
-/
def check_5139f0d95453_15 : Rule :=
  ⟨"自治州、设区的市人民政府土地管理部门管辖本行政区域内的下列土地违法案件：", .candidate, ["发生在县一级未办理法定用地手续而允许占用土地，或者超越批准权限、违反法定审批程序非法批准占用土地的", "同级人民政府和上级土地管理部门交办的", "在本行政区域内有重大影响的"]⟩
theorem rule_5139f0d95453_15 (e : Evidence) :
    confirmed check_5139f0d95453_15 e = true ↔ e.sameCase = true ∧ e.common check_5139f0d95453_15.head = .yes ∧
      (∃ s ∈ check_5139f0d95453_15.items, matched check_5139f0d95453_15 e s = true) ∧
      (requiresAll check_5139f0d95453_15.mode = true → ∀ s ∈ check_5139f0d95453_15.items, accounted check_5139f0d95453_15 e s = true) :=
  confirmed_iff check_5139f0d95453_15 e
set_option maxRecDepth 4096 in
example : tests check_5139f0d95453_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第十六条（节选）　省人民政府土地管理部门管辖本省行政区域内的下列土地违法案件：（一）发生在自治州、设区的市一级未办理法定用地手续而允许占用土地，或者超越批准权限、违反法定审批程序非法占用土地的；（二）省人民政府和国务院土地管理部门交办的；（三）在本省范围内有重大影响的。
连续编号分项核对·列举事项的分项归属
-/
def check_5139f0d95453_16 : Rule :=
  ⟨"省人民政府土地管理部门管辖本省行政区域内的下列土地违法案件：", .candidate, ["发生在自治州、设区的市一级未办理法定用地手续而允许占用土地，或者超越批准权限、违反法定审批程序非法占用土地的", "省人民政府和国务院土地管理部门交办的", "在本省范围内有重大影响的"]⟩
theorem rule_5139f0d95453_16 (e : Evidence) :
    confirmed check_5139f0d95453_16 e = true ↔ e.sameCase = true ∧ e.common check_5139f0d95453_16.head = .yes ∧
      (∃ s ∈ check_5139f0d95453_16.items, matched check_5139f0d95453_16 e s = true) ∧
      (requiresAll check_5139f0d95453_16.mode = true → ∀ s ∈ check_5139f0d95453_16.items, accounted check_5139f0d95453_16 e s = true) :=
  confirmed_iff check_5139f0d95453_16 e
set_option maxRecDepth 4096 in
example : tests check_5139f0d95453_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第二十二条（节选）　土地管理部门在土地违法案件调查结束后，应当分别下列情况依法予以处理：（一）违法事实清楚、证据确凿的，依法作出土地违法行为的行政处理决定；（二）应当给予当事人行政处分的，移送其任免机关或者行政监察部门处理；（三）触犯刑律、构成犯罪的，移送司法机关依法追究刑事责任；（四）违法行为轻微并能及时纠正的，可以不予行政处罚；（五）违法事实不能成立的，撤销案件。
连续编号分项核对·列举事项的分项归属
-/
def check_5139f0d95453_22 : Rule :=
  ⟨"土地管理部门在土地违法案件调查结束后，应当分别下列情况依法予以处理：", .candidate, ["违法事实清楚、证据确凿的，依法作出土地违法行为的行政处理决定", "应当给予当事人行政处分的，移送其任免机关或者行政监察部门处理", "触犯刑律、构成犯罪的，移送司法机关依法追究刑事责任", "违法行为轻微并能及时纠正的，可以不予行政处罚", "违法事实不能成立的，撤销案件"]⟩
theorem rule_5139f0d95453_22 (e : Evidence) :
    confirmed check_5139f0d95453_22 e = true ↔ e.sameCase = true ∧ e.common check_5139f0d95453_22.head = .yes ∧
      (∃ s ∈ check_5139f0d95453_22.items, matched check_5139f0d95453_22 e s = true) ∧
      (requiresAll check_5139f0d95453_22.mode = true → ∀ s ∈ check_5139f0d95453_22.items, accounted check_5139f0d95453_22 e s = true) :=
  confirmed_iff check_5139f0d95453_22 e
set_option maxRecDepth 4096 in
example : tests check_5139f0d95453_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第二十九条（节选）　发生重大地方金融风险事件，影响区域金融稳定或者社会秩序的，相关单位和部门按照下列规定做好风险防范和处置工作：（一）地方金融监督管理部门应当加强与所在地国务院金融管理部门派出机构的信息共享和金融风险防范处置协作，按照各自职责开展金融风险监测、评估和预警，牵头做好案件性质认定、移送和风险防范处置工作；（二）公安机关负责查处涉嫌金融犯罪活动，依法采取相关措施；（三）市场监督管理部门对涉嫌违法违规开展金融业务的，暂停办理登记和备案相关事项；对违法违规金融类广告，责令停止发布，并依法予以查处；（四）网信、通信管理等部门对涉嫌违法违规开展金融业务的，依法采取暂停相关业务以及关闭网站、移动应用程序等处置措施；（五）县级以上人民政府其他行业主管部门，人民法院、人民检察院按照各自职责做好金融风险防范和处置工作。
连续编号分项核对·列举事项的分项归属
-/
def check_3267d4dc36fb_29 : Rule :=
  ⟨"发生重大地方金融风险事件，影响区域金融稳定或者社会秩序的，相关单位和部门按照下列规定做好风险防范和处置工作：", .candidate, ["地方金融监督管理部门应当加强与所在地国务院金融管理部门派出机构的信息共享和金融风险防范处置协作，按照各自职责开展金融风险监测、评估和预警，牵头做好案件性质认定、移送和风险防范处置工作", "公安机关负责查处涉嫌金融犯罪活动，依法采取相关措施", "市场监督管理部门对涉嫌违法违规开展金融业务的，暂停办理登记和备案相关事项；对违法违规金融类广告，责令停止发布，并依法予以查处", "网信、通信管理等部门对涉嫌违法违规开展金融业务的，依法采取暂停相关业务以及关闭网站、移动应用程序等处置措施", "县级以上人民政府其他行业主管部门，人民法院、人民检察院按照各自职责做好金融风险防范和处置工作"]⟩
theorem rule_3267d4dc36fb_29 (e : Evidence) :
    confirmed check_3267d4dc36fb_29 e = true ↔ e.sameCase = true ∧ e.common check_3267d4dc36fb_29.head = .yes ∧
      (∃ s ∈ check_3267d4dc36fb_29.items, matched check_3267d4dc36fb_29 e s = true) ∧
      (requiresAll check_3267d4dc36fb_29.mode = true → ∀ s ∈ check_3267d4dc36fb_29.items, accounted check_3267d4dc36fb_29 e s = true) :=
  confirmed_iff check_3267d4dc36fb_29 e
set_option maxRecDepth 4096 in
example : tests check_3267d4dc36fb_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第四十条（节选）　学生人身伤害事故发生后，任何单位和个人不得采用下列违法方式表达意见和要求：（一）侮辱、威胁、恐吓、故意伤害教职工、学生或者非法限制教职工、学生人身自由；（二）在学校停放尸体；（三）围堵学校或者进入学校扰乱教育教学活动；（四）侵占、毁损学校房屋、设施设备；（五）蓄意进行不实报道或者制造、散布谣言；（六）其他违法方式。
连续编号分项核对·列举禁令的行为命中
-/
def check_9d2f422ff47c_40 : Rule :=
  ⟨"学生人身伤害事故发生后，任何单位和个人不得采用下列违法方式表达意见和要求：", .prohibited, ["侮辱、威胁、恐吓、故意伤害教职工、学生或者非法限制教职工、学生人身自由", "在学校停放尸体", "围堵学校或者进入学校扰乱教育教学活动", "侵占、毁损学校房屋、设施设备", "蓄意进行不实报道或者制造、散布谣言", "其他违法方式"]⟩
theorem rule_9d2f422ff47c_40 (e : Evidence) :
    confirmed check_9d2f422ff47c_40 e = true ↔ e.sameCase = true ∧ e.common check_9d2f422ff47c_40.head = .yes ∧
      (∃ s ∈ check_9d2f422ff47c_40.items, matched check_9d2f422ff47c_40 e s = true) ∧
      (requiresAll check_9d2f422ff47c_40.mode = true → ∀ s ∈ check_9d2f422ff47c_40.items, accounted check_9d2f422ff47c_40 e s = true) :=
  confirmed_iff check_9d2f422ff47c_40 e
set_option maxRecDepth 4096 in
example : tests check_9d2f422ff47c_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第二十六条（节选）　政府设立的研究开发机构、高等院校转化科技成果所获得的收入全部留归单位，在依法给予有关组织和人员奖励和报酬后，主要用于下列事项：（一）科学技术研究与开发；（二）科技成果转化机构的运行和发展；（三）知识产权申请、管理和保护；（四）科技成果转化人才培养；（五）其他与科技成果转化相关的工作。
连续编号分项核对·列举事项的分项归属
-/
def check_47414119b925_26 : Rule :=
  ⟨"政府设立的研究开发机构、高等院校转化科技成果所获得的收入全部留归单位，在依法给予有关组织和人员奖励和报酬后，主要用于下列事项：", .candidate, ["科学技术研究与开发", "科技成果转化机构的运行和发展", "知识产权申请、管理和保护", "科技成果转化人才培养", "其他与科技成果转化相关的工作"]⟩
theorem rule_47414119b925_26 (e : Evidence) :
    confirmed check_47414119b925_26 e = true ↔ e.sameCase = true ∧ e.common check_47414119b925_26.head = .yes ∧
      (∃ s ∈ check_47414119b925_26.items, matched check_47414119b925_26 e s = true) ∧
      (requiresAll check_47414119b925_26.mode = true → ∀ s ∈ check_47414119b925_26.items, accounted check_47414119b925_26 e s = true) :=
  confirmed_iff check_47414119b925_26 e
set_option maxRecDepth 4096 in
example : tests check_47414119b925_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第十八条（节选）　下列人员的普通话水平应当分别按照国家规定达到相应的等级标准：（一）国家机关工作人员的普通话应当达到三级甲等以上水平；（二）学校及其他教育机构的教师的普通话应当达到二级乙等以上水平，其中语文教师和对外汉语教学教师的普通话应当达到二级甲等以上水平，普通话教师和语音教师的普通话应当达到一级乙等以上水平，学校及其他教育机构教学辅导人员的普通话应当达到三级甲等以上水平；（三）广播电视播出机构的播音员、节目主持人和影视话剧演员的普通话应当达到一级乙等以上水平，其中省级电台、电视台播音员和节目主持人的普通话应当达到一级甲等水平；（四）公共服务行业从业人员的普通话应当达到三级乙等以上水平，其中播音员、解说员、导游员、话务员、律师、星级宾馆服务员等特定岗位人员的普通话应当达到二级乙等以上水平；（五）大中专学生毕业时的普通话应当达到三级甲等以上水平，其中师范类专业学生毕业时的普通话应当达到二级乙等以上水平。
连续编号分项核对·列举事项的分项归属
-/
def check_113011d98c25_18 : Rule :=
  ⟨"下列人员的普通话水平应当分别按照国家规定达到相应的等级标准：", .candidate, ["国家机关工作人员的普通话应当达到三级甲等以上水平", "学校及其他教育机构的教师的普通话应当达到二级乙等以上水平，其中语文教师和对外汉语教学教师的普通话应当达到二级甲等以上水平，普通话教师和语音教师的普通话应当达到一级乙等以上水平，学校及其他教育机构教学辅导人员的普通话应当达到三级甲等以上水平", "广播电视播出机构的播音员、节目主持人和影视话剧演员的普通话应当达到一级乙等以上水平，其中省级电台、电视台播音员和节目主持人的普通话应当达到一级甲等水平", "公共服务行业从业人员的普通话应当达到三级乙等以上水平，其中播音员、解说员、导游员、话务员、律师、星级宾馆服务员等特定岗位人员的普通话应当达到二级乙等以上水平", "大中专学生毕业时的普通话应当达到三级甲等以上水平，其中师范类专业学生毕业时的普通话应当达到二级乙等以上水平"]⟩
theorem rule_113011d98c25_18 (e : Evidence) :
    confirmed check_113011d98c25_18 e = true ↔ e.sameCase = true ∧ e.common check_113011d98c25_18.head = .yes ∧
      (∃ s ∈ check_113011d98c25_18.items, matched check_113011d98c25_18 e s = true) ∧
      (requiresAll check_113011d98c25_18.mode = true → ∀ s ∈ check_113011d98c25_18.items, accounted check_113011d98c25_18 e s = true) :=
  confirmed_iff check_113011d98c25_18 e
set_option maxRecDepth 4096 in
example : tests check_113011d98c25_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第四十九条（节选）　省人民政府自然资源主管部门根据授权对设区的市（自治州）、县（市、区）人民政府及其有关部门下列土地利用和土地管理情况进行督察：（一）耕地保护情况；（二）土地节约集约利用情况；（三）国土空间规划编制和实施情况；（四）国家和本省有关土地管理重大决策落实情况；（五）土地管理法律、法规执行情况；（六）其他土地利用和土地管理情况。
连续编号分项核对·列举事项的分项归属
-/
def check_291b9d3cfd4d_49 : Rule :=
  ⟨"省人民政府自然资源主管部门根据授权对设区的市（自治州）、县（市、区）人民政府及其有关部门下列土地利用和土地管理情况进行督察：", .candidate, ["耕地保护情况", "土地节约集约利用情况", "国土空间规划编制和实施情况", "国家和本省有关土地管理重大决策落实情况", "土地管理法律、法规执行情况", "其他土地利用和土地管理情况"]⟩
theorem rule_291b9d3cfd4d_49 (e : Evidence) :
    confirmed check_291b9d3cfd4d_49 e = true ↔ e.sameCase = true ∧ e.common check_291b9d3cfd4d_49.head = .yes ∧
      (∃ s ∈ check_291b9d3cfd4d_49.items, matched check_291b9d3cfd4d_49 e s = true) ∧
      (requiresAll check_291b9d3cfd4d_49.mode = true → ∀ s ∈ check_291b9d3cfd4d_49.items, accounted check_291b9d3cfd4d_49 e s = true) :=
  confirmed_iff check_291b9d3cfd4d_49 e
set_option maxRecDepth 4096 in
example : tests check_291b9d3cfd4d_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第十七条（节选）　依法必须进行招标的项目，招标人可以采用自行招标或者委托招标的组织形式，采用自行招标的应当向项目审批部门报送以下材料，由项目审批部门核准：（一）项目法人营业执照或者项目法人组建文件；（二）与招标项目相适应的专业技术力量情况；（三）内设的招标机构或者专职招标业务人员的基本情况；（四）拟使用的专家库情况；（五）其他材料。
连续编号分项核对·列举事项的分项归属
-/
def check_4067b4996b07_17 : Rule :=
  ⟨"依法必须进行招标的项目，招标人可以采用自行招标或者委托招标的组织形式，采用自行招标的应当向项目审批部门报送以下材料，由项目审批部门核准：", .candidate, ["项目法人营业执照或者项目法人组建文件", "与招标项目相适应的专业技术力量情况", "内设的招标机构或者专职招标业务人员的基本情况", "拟使用的专家库情况", "其他材料"]⟩
theorem rule_4067b4996b07_17 (e : Evidence) :
    confirmed check_4067b4996b07_17 e = true ↔ e.sameCase = true ∧ e.common check_4067b4996b07_17.head = .yes ∧
      (∃ s ∈ check_4067b4996b07_17.items, matched check_4067b4996b07_17 e s = true) ∧
      (requiresAll check_4067b4996b07_17.mode = true → ∀ s ∈ check_4067b4996b07_17.items, accounted check_4067b4996b07_17 e s = true) :=
  confirmed_iff check_4067b4996b07_17 e
set_option maxRecDepth 4096 in
example : tests check_4067b4996b07_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第十五条（节选）　发生火灾可能性较大或者发生火灾可能造成重大人身伤亡、财产损失的消防安全重点单位，除应当履行本办法第十四条规定的职责以外，还应当履行下列消防安全职责：（一）确定消防安全管理人，组织实施本单位的消防安全管理工作；（二）建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理；（三）实行每日防火巡查，并建立巡查记录；（四）对职工进行岗前消防安全培训，定期组织消防安全培训和消防演练。
连续编号分项核对·列举事项的分项归属
-/
def check_043552042f00_15 : Rule :=
  ⟨"发生火灾可能性较大或者发生火灾可能造成重大人身伤亡、财产损失的消防安全重点单位，除应当履行本办法第十四条规定的职责以外，还应当履行下列消防安全职责：", .candidate, ["确定消防安全管理人，组织实施本单位的消防安全管理工作", "建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理", "实行每日防火巡查，并建立巡查记录", "对职工进行岗前消防安全培训，定期组织消防安全培训和消防演练"]⟩
theorem rule_043552042f00_15 (e : Evidence) :
    confirmed check_043552042f00_15 e = true ↔ e.sameCase = true ∧ e.common check_043552042f00_15.head = .yes ∧
      (∃ s ∈ check_043552042f00_15.items, matched check_043552042f00_15 e s = true) ∧
      (requiresAll check_043552042f00_15.mode = true → ∀ s ∈ check_043552042f00_15.items, accounted check_043552042f00_15 e s = true) :=
  confirmed_iff check_043552042f00_15 e
set_option maxRecDepth 4096 in
example : tests check_043552042f00_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第五十八条（节选）　机动车在高速公路通行，有下列行为之一的，处二百元罚款：（一）驾驶禁止驶入的机动车进入的；（二）行驶速度低于规定最低时速的；（三）未按照规定保持行车间距的；（四）低能见度气象条件下未按照规定行驶的；（五）倒车、逆行、穿越中央分隔带掉头或者在车行道内停车的；（六）在匝道、加速车道或者减速车道上超车的；（七）骑、轧车行道分界线的；（八）非紧急情况下在应急车道或路肩行驶或停车的；（九）营运车辆在高速公路上上下乘客的；（十）发生故障后不迅速报警的；（十一）试车或者学习驾驶机动车的；（十二）货运机动车车厢内载人的；（十三）非救援车、清障车拖曳、牵引机动车的；（十四）救援车、清障车执行救援、清障任务时，未开启示警灯和危险报警闪光灯的。
连续编号分项核对·择一事由的触发
-/
def check_bd2f37a387fe_58 : Rule :=
  ⟨"机动车在高速公路通行，有下列行为之一的，处二百元罚款：", .reason, ["驾驶禁止驶入的机动车进入的", "行驶速度低于规定最低时速的", "未按照规定保持行车间距的", "低能见度气象条件下未按照规定行驶的", "倒车、逆行、穿越中央分隔带掉头或者在车行道内停车的", "在匝道、加速车道或者减速车道上超车的", "骑、轧车行道分界线的", "非紧急情况下在应急车道或路肩行驶或停车的", "营运车辆在高速公路上上下乘客的", "发生故障后不迅速报警的", "试车或者学习驾驶机动车的", "货运机动车车厢内载人的", "非救援车、清障车拖曳、牵引机动车的", "救援车、清障车执行救援、清障任务时，未开启示警灯和危险报警闪光灯的"]⟩
theorem rule_bd2f37a387fe_58 (e : Evidence) :
    confirmed check_bd2f37a387fe_58 e = true ↔ e.sameCase = true ∧ e.common check_bd2f37a387fe_58.head = .yes ∧
      (∃ s ∈ check_bd2f37a387fe_58.items, matched check_bd2f37a387fe_58 e s = true) ∧
      (requiresAll check_bd2f37a387fe_58.mode = true → ∀ s ∈ check_bd2f37a387fe_58.items, accounted check_bd2f37a387fe_58 e s = true) :=
  confirmed_iff check_bd2f37a387fe_58 e
set_option maxRecDepth 4096 in
example : tests check_bd2f37a387fe_58 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第十四条（节选）　审计机关对下列事业组织和社会团体的财务收支、资产管理进行审计监督：（一）有财政拨款的事业组织和社会团体；（二）行使行政管理职能和有行政事业性收费的事业组织和社会团体；（三）资产涉及社会公众利益的事业组织和社会团体。
连续编号分项核对·列举事项的分项归属
-/
def check_eea4adf1c38c_14 : Rule :=
  ⟨"审计机关对下列事业组织和社会团体的财务收支、资产管理进行审计监督：", .candidate, ["有财政拨款的事业组织和社会团体", "行使行政管理职能和有行政事业性收费的事业组织和社会团体", "资产涉及社会公众利益的事业组织和社会团体"]⟩
theorem rule_eea4adf1c38c_14 (e : Evidence) :
    confirmed check_eea4adf1c38c_14 e = true ↔ e.sameCase = true ∧ e.common check_eea4adf1c38c_14.head = .yes ∧
      (∃ s ∈ check_eea4adf1c38c_14.items, matched check_eea4adf1c38c_14 e s = true) ∧
      (requiresAll check_eea4adf1c38c_14.mode = true → ∀ s ∈ check_eea4adf1c38c_14.items, accounted check_eea4adf1c38c_14 e s = true) :=
  confirmed_iff check_eea4adf1c38c_14 e
set_option maxRecDepth 4096 in
example : tests check_eea4adf1c38c_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第十五条（节选）　审计机关对下列资产投资或者融资为主的基本建设项目、技术改造项目（以下统称建设项目）进行审计监督：（一）财政性资金；（二）企业事业组织管理和使用的国有资产；（三）国有企业和事业组织自筹资金或者银行贷款；（四）国际组织和外国政府援助资金、贷款；（五）社会公益性资金。
连续编号分项核对·列举事项的分项归属
-/
def check_eea4adf1c38c_15 : Rule :=
  ⟨"审计机关对下列资产投资或者融资为主的基本建设项目、技术改造项目（以下统称建设项目）进行审计监督：", .candidate, ["财政性资金", "企业事业组织管理和使用的国有资产", "国有企业和事业组织自筹资金或者银行贷款", "国际组织和外国政府援助资金、贷款", "社会公益性资金"]⟩
theorem rule_eea4adf1c38c_15 (e : Evidence) :
    confirmed check_eea4adf1c38c_15 e = true ↔ e.sameCase = true ∧ e.common check_eea4adf1c38c_15.head = .yes ∧
      (∃ s ∈ check_eea4adf1c38c_15.items, matched check_eea4adf1c38c_15 e s = true) ∧
      (requiresAll check_eea4adf1c38c_15.mode = true → ∀ s ∈ check_eea4adf1c38c_15.items, accounted check_eea4adf1c38c_15 e s = true) :=
  confirmed_iff check_eea4adf1c38c_15 e
set_option maxRecDepth 4096 in
example : tests check_eea4adf1c38c_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第八条（节选）　工会对用人单位的下列事项实施监督：（一）平等就业情况；（二）劳动合同的订立、履行、变更、解除或者终止情况；（三）集体协商情况和集体合同的订立、履行情况；（四）劳动时间、休息、休假等的规定执行情况；（五）工资报酬、福利待遇、社会保险、住房公积金等的规定执行情况；（六）安全生产、职业病防治、劳动保护措施规定和强制性国家标准执行情况，对生产安全事故、职业病危害事故等的处理情况；（七）对女职工、未成年工和残疾职工等的特殊保护规定执行情况；（八）劳务派遣用工情况和劳务派遣人员合法权益保障情况；（九）职工职业培训及其经费提取、使用等规定执行情况；（十）涉及职工切身利益的内部规章制度的制定、修改和执行情况；（十一）职工大会、职工代表大会等保障职工权益的民主管理制度的建立和执行情况；（十二）法律法规规定的其他工会劳动法律监督事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e849a244c811_8 : Rule :=
  ⟨"工会对用人单位的下列事项实施监督：", .candidate, ["平等就业情况", "劳动合同的订立、履行、变更、解除或者终止情况", "集体协商情况和集体合同的订立、履行情况", "劳动时间、休息、休假等的规定执行情况", "工资报酬、福利待遇、社会保险、住房公积金等的规定执行情况", "安全生产、职业病防治、劳动保护措施规定和强制性国家标准执行情况，对生产安全事故、职业病危害事故等的处理情况", "对女职工、未成年工和残疾职工等的特殊保护规定执行情况", "劳务派遣用工情况和劳务派遣人员合法权益保障情况", "职工职业培训及其经费提取、使用等规定执行情况", "涉及职工切身利益的内部规章制度的制定、修改和执行情况", "职工大会、职工代表大会等保障职工权益的民主管理制度的建立和执行情况", "法律法规规定的其他工会劳动法律监督事项"]⟩
theorem rule_e849a244c811_8 (e : Evidence) :
    confirmed check_e849a244c811_8 e = true ↔ e.sameCase = true ∧ e.common check_e849a244c811_8.head = .yes ∧
      (∃ s ∈ check_e849a244c811_8.items, matched check_e849a244c811_8 e s = true) ∧
      (requiresAll check_e849a244c811_8.mode = true → ∀ s ∈ check_e849a244c811_8.items, accounted check_e849a244c811_8 e s = true) :=
  confirmed_iff check_e849a244c811_8 e
set_option maxRecDepth 4096 in
example : tests check_e849a244c811_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第五十五条（节选）　本条例中下列用语的含义：（一）数据，是指任何以电子或者其他方式对信息的记录；（二）公共数据，是指本省国家机关、法律法规授权的具有管理公共事务职能的组织和供水、供电、供气、供热、通信、公共交通、教育、医疗、文化、旅游等公共企事业单位（统称公共管理和服务机构）在依法履行职责或者提供公共服务过程中收集、产生的数据，以及中央国家机关派驻本省的机关或者派出机构根据本省应用需求提供的数据；（三）非公共数据，是指公共管理和服务机构以外的自然人、法人和非法人组织依法开展活动所产生、获取或者加工处理的各类数据；（四）衍生数据，是指数据处理者对其享有使用权的数据，在保护各方合法权益前提下，通过利用专业知识加工、建模分析、关键信息提取等方式实现数据内容、形式、结构等实质改变，从而显著提升数据价值形成的数据；（五）数据处理，是指数据的收集、存储、使用、加工、传输、提供、公开、删除、销毁等。
连续编号分项核对·列举事项的分项归属
-/
def check_466adab482f1_55 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["数据，是指任何以电子或者其他方式对信息的记录", "公共数据，是指本省国家机关、法律法规授权的具有管理公共事务职能的组织和供水、供电、供气、供热、通信、公共交通、教育、医疗、文化、旅游等公共企事业单位（统称公共管理和服务机构）在依法履行职责或者提供公共服务过程中收集、产生的数据，以及中央国家机关派驻本省的机关或者派出机构根据本省应用需求提供的数据", "非公共数据，是指公共管理和服务机构以外的自然人、法人和非法人组织依法开展活动所产生、获取或者加工处理的各类数据", "衍生数据，是指数据处理者对其享有使用权的数据，在保护各方合法权益前提下，通过利用专业知识加工、建模分析、关键信息提取等方式实现数据内容、形式、结构等实质改变，从而显著提升数据价值形成的数据", "数据处理，是指数据的收集、存储、使用、加工、传输、提供、公开、删除、销毁等"]⟩
theorem rule_466adab482f1_55 (e : Evidence) :
    confirmed check_466adab482f1_55 e = true ↔ e.sameCase = true ∧ e.common check_466adab482f1_55.head = .yes ∧
      (∃ s ∈ check_466adab482f1_55.items, matched check_466adab482f1_55 e s = true) ∧
      (requiresAll check_466adab482f1_55.mode = true → ∀ s ∈ check_466adab482f1_55.items, accounted check_466adab482f1_55 e s = true) :=
  confirmed_iff check_466adab482f1_55 e
set_option maxRecDepth 4096 in
example : tests check_466adab482f1_55 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第九条（节选）　制定和调整下列关系公众切身利益的政府指导价、政府定价，应当进行听证：（一）国家举办的高中、中专、大学学历教育收费和公立医疗机构基本医疗服务收费、殡葬基本服务价格等公益性服务价格；（二）城市公共交通票价（含出租车）、有线电视收视维护费、国家级风景名胜区重要游览参观点门票价格等公用事业价格；（三）价格听证目录中的其他服务价格。
连续编号分项核对·列举事项的分项归属
-/
def check_5b96e9738f0e_9 : Rule :=
  ⟨"制定和调整下列关系公众切身利益的政府指导价、政府定价，应当进行听证：", .candidate, ["国家举办的高中、中专、大学学历教育收费和公立医疗机构基本医疗服务收费、殡葬基本服务价格等公益性服务价格", "城市公共交通票价（含出租车）、有线电视收视维护费、国家级风景名胜区重要游览参观点门票价格等公用事业价格", "价格听证目录中的其他服务价格"]⟩
theorem rule_5b96e9738f0e_9 (e : Evidence) :
    confirmed check_5b96e9738f0e_9 e = true ↔ e.sameCase = true ∧ e.common check_5b96e9738f0e_9.head = .yes ∧
      (∃ s ∈ check_5b96e9738f0e_9.items, matched check_5b96e9738f0e_9 e s = true) ∧
      (requiresAll check_5b96e9738f0e_9.mode = true → ∀ s ∈ check_5b96e9738f0e_9.items, accounted check_5b96e9738f0e_9 e s = true) :=
  confirmed_iff check_5b96e9738f0e_9 e
set_option maxRecDepth 4096 in
example : tests check_5b96e9738f0e_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第三十三条（节选）　禁止在民用航空无线电台（站）电磁环境保护区域内，从事影响电磁环境的下列活动：（一）修建架空高压输电线、架空金属线、铁路、公路、电力排灌站；（二）存放金属堆积物；（三）从事掘土、采砂、采石等改变地形地貌的活动；（四）国务院民用航空主管部门、无线电主管部门规定的其他影响机场电磁环境的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_98fe292538e0_33 : Rule :=
  ⟨"禁止在民用航空无线电台（站）电磁环境保护区域内，从事影响电磁环境的下列活动：", .candidate, ["修建架空高压输电线、架空金属线、铁路、公路、电力排灌站", "存放金属堆积物", "从事掘土、采砂、采石等改变地形地貌的活动", "国务院民用航空主管部门、无线电主管部门规定的其他影响机场电磁环境的行为"]⟩
theorem rule_98fe292538e0_33 (e : Evidence) :
    confirmed check_98fe292538e0_33 e = true ↔ e.sameCase = true ∧ e.common check_98fe292538e0_33.head = .yes ∧
      (∃ s ∈ check_98fe292538e0_33.items, matched check_98fe292538e0_33 e s = true) ∧
      (requiresAll check_98fe292538e0_33.mode = true → ∀ s ∈ check_98fe292538e0_33.items, accounted check_98fe292538e0_33 e s = true) :=
  confirmed_iff check_98fe292538e0_33 e
set_option maxRecDepth 4096 in
example : tests check_98fe292538e0_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第十一条（节选）　设区的市、自治州人民政府自然资源主管部门负责组织实施下列基础测绘工作：（一）建立、复测和维护测绘基准体系，包括本行政区域空间坐标、高程基准框架和似大地水准面模型及相关测量标志；（二）测制、更新本行政区域（含水域水下）千分之一、五百分之一、城镇开发边界内两千分之一国家基本比例尺地图和数字化产品；（三）建设、更新和维护本级基础地理信息数据库和地理信息公共服务平台；（四）统筹获取、处理和分发省级影像成果以外的航天航空遥感影像数据；（五）建设城市级实景三维和按需建设部件级实景三维；（六）开展应急测绘和编制本级公益性地图；（七）省和设区的市（自治州）确定的其他基础测绘工作。
连续编号分项核对·列举事项的分项归属
-/
def check_9f50402cc913_11 : Rule :=
  ⟨"设区的市、自治州人民政府自然资源主管部门负责组织实施下列基础测绘工作：", .candidate, ["建立、复测和维护测绘基准体系，包括本行政区域空间坐标、高程基准框架和似大地水准面模型及相关测量标志", "测制、更新本行政区域（含水域水下）千分之一、五百分之一、城镇开发边界内两千分之一国家基本比例尺地图和数字化产品", "建设、更新和维护本级基础地理信息数据库和地理信息公共服务平台", "统筹获取、处理和分发省级影像成果以外的航天航空遥感影像数据", "建设城市级实景三维和按需建设部件级实景三维", "开展应急测绘和编制本级公益性地图", "省和设区的市（自治州）确定的其他基础测绘工作"]⟩
theorem rule_9f50402cc913_11 (e : Evidence) :
    confirmed check_9f50402cc913_11 e = true ↔ e.sameCase = true ∧ e.common check_9f50402cc913_11.head = .yes ∧
      (∃ s ∈ check_9f50402cc913_11.items, matched check_9f50402cc913_11 e s = true) ∧
      (requiresAll check_9f50402cc913_11.mode = true → ∀ s ∈ check_9f50402cc913_11.items, accounted check_9f50402cc913_11 e s = true) :=
  confirmed_iff check_9f50402cc913_11 e
set_option maxRecDepth 4096 in
example : tests check_9f50402cc913_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第五条（节选）　下列涉案物，委托人应当委托价格鉴证机构进行价格鉴证：（一）刑事案件的涉案物；（二）行政案件中的追缴物、没收物、有价格争议的其他涉案物；（三）民事案件的双方当事人对价格有争议且协商不成的涉案物。
连续编号分项核对·列举事项的分项归属
-/
def check_1e5077812212_5 : Rule :=
  ⟨"下列涉案物，委托人应当委托价格鉴证机构进行价格鉴证：", .candidate, ["刑事案件的涉案物", "行政案件中的追缴物、没收物、有价格争议的其他涉案物", "民事案件的双方当事人对价格有争议且协商不成的涉案物"]⟩
theorem rule_1e5077812212_5 (e : Evidence) :
    confirmed check_1e5077812212_5 e = true ↔ e.sameCase = true ∧ e.common check_1e5077812212_5.head = .yes ∧
      (∃ s ∈ check_1e5077812212_5.items, matched check_1e5077812212_5 e s = true) ∧
      (requiresAll check_1e5077812212_5.mode = true → ∀ s ∈ check_1e5077812212_5.items, accounted check_1e5077812212_5 e s = true) :=
  confirmed_iff check_1e5077812212_5 e
set_option maxRecDepth 4096 in
example : tests check_1e5077812212_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第十三条（节选）　价格鉴证应当按照下列程序进行：（一）委托人委托；（二）价格鉴证机构受理；（三）价格鉴证机构指派或者组织、聘请专业人员调查取证、勘测检验并进行综合分析论证；（四）价格鉴证机构出具价格鉴证结论书。
连续编号分项核对·分项程序中的适用步骤记录
-/
def check_1e5077812212_13 : Rule :=
  ⟨"价格鉴证应当按照下列程序进行：", .procedure, ["委托人委托", "价格鉴证机构受理", "价格鉴证机构指派或者组织、聘请专业人员调查取证、勘测检验并进行综合分析论证", "价格鉴证机构出具价格鉴证结论书"]⟩
theorem rule_1e5077812212_13 (e : Evidence) :
    confirmed check_1e5077812212_13 e = true ↔ e.sameCase = true ∧ e.common check_1e5077812212_13.head = .yes ∧
      (∃ s ∈ check_1e5077812212_13.items, matched check_1e5077812212_13 e s = true) ∧
      (requiresAll check_1e5077812212_13.mode = true → ∀ s ∈ check_1e5077812212_13.items, accounted check_1e5077812212_13 e s = true) :=
  confirmed_iff check_1e5077812212_13 e
set_option maxRecDepth 4096 in
example : tests check_1e5077812212_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第十三条（节选）　下列公共场所禁止吸烟：（一）医院的病房、诊室、候诊室；（二）托幼机构、少儿活动场所、学校教室、学生宿舍以及其他未成年人集中活动的场所；（三）车站、港口、机场的旅客等候室、售票厅和公共交通工具的车厢、船舱、机舱内；（四）图书阅览室、展览厅、影剧院演出场所；（五）人民政府规定的其他公共场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_e37cac71110d_13 : Rule :=
  ⟨"下列公共场所禁止吸烟：", .prohibited, ["医院的病房、诊室、候诊室", "托幼机构、少儿活动场所、学校教室、学生宿舍以及其他未成年人集中活动的场所", "车站、港口、机场的旅客等候室、售票厅和公共交通工具的车厢、船舱、机舱内", "图书阅览室、展览厅、影剧院演出场所", "人民政府规定的其他公共场所"]⟩
theorem rule_e37cac71110d_13 (e : Evidence) :
    confirmed check_e37cac71110d_13 e = true ↔ e.sameCase = true ∧ e.common check_e37cac71110d_13.head = .yes ∧
      (∃ s ∈ check_e37cac71110d_13.items, matched check_e37cac71110d_13 e s = true) ∧
      (requiresAll check_e37cac71110d_13.mode = true → ∀ s ∈ check_e37cac71110d_13.items, accounted check_e37cac71110d_13 e s = true) :=
  confirmed_iff check_e37cac71110d_13 e
set_option maxRecDepth 4096 in
example : tests check_e37cac71110d_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第三十条（节选）　新建物业建设单位应当按照下列标准配置物业管理用房：（一）建筑面积不少于建筑物总面积的千分之二，最低不少于八十平方米；（二）具备水、电、采光、通风等正常使用功能的地面以上独立成套装修房屋；设置在无电梯的楼房的，所在楼层不得高于四楼。
连续编号分项核对·列举事项的分项归属
-/
def check_f6cb45b649f8_30 : Rule :=
  ⟨"新建物业建设单位应当按照下列标准配置物业管理用房：", .candidate, ["建筑面积不少于建筑物总面积的千分之二，最低不少于八十平方米", "具备水、电、采光、通风等正常使用功能的地面以上独立成套装修房屋；设置在无电梯的楼房的，所在楼层不得高于四楼"]⟩
theorem rule_f6cb45b649f8_30 (e : Evidence) :
    confirmed check_f6cb45b649f8_30 e = true ↔ e.sameCase = true ∧ e.common check_f6cb45b649f8_30.head = .yes ∧
      (∃ s ∈ check_f6cb45b649f8_30.items, matched check_f6cb45b649f8_30 e s = true) ∧
      (requiresAll check_f6cb45b649f8_30.mode = true → ∀ s ∈ check_f6cb45b649f8_30.items, accounted check_f6cb45b649f8_30 e s = true) :=
  confirmed_iff check_f6cb45b649f8_30 e
set_option maxRecDepth 4096 in
example : tests check_f6cb45b649f8_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第三十七条（节选）　重点排污单位应当依法公开以下环境信息，接受社会监督：（一）主要污染物的名称、排放方式、排放浓度和总量、超标排放情况；（二）防治污染设施的建设和运行情况；（三）环境保护行政许可和行政处罚情况；（四）突发环境事件应急预案；（五）环境信用；（六）其他应当公开的信息。
连续编号分项核对·逐项要求的履行记录
-/
def check_42e9a6b7bb1e_37 : Rule :=
  ⟨"重点排污单位应当依法公开以下环境信息，接受社会监督：", .duty, ["主要污染物的名称、排放方式、排放浓度和总量、超标排放情况", "防治污染设施的建设和运行情况", "环境保护行政许可和行政处罚情况", "突发环境事件应急预案", "环境信用", "其他应当公开的信息"]⟩
theorem rule_42e9a6b7bb1e_37 (e : Evidence) :
    confirmed check_42e9a6b7bb1e_37 e = true ↔ e.sameCase = true ∧ e.common check_42e9a6b7bb1e_37.head = .yes ∧
      (∃ s ∈ check_42e9a6b7bb1e_37.items, matched check_42e9a6b7bb1e_37 e s = true) ∧
      (requiresAll check_42e9a6b7bb1e_37.mode = true → ∀ s ∈ check_42e9a6b7bb1e_37.items, accounted check_42e9a6b7bb1e_37 e s = true) :=
  confirmed_iff check_42e9a6b7bb1e_37 e
set_option maxRecDepth 4096 in
example : tests check_42e9a6b7bb1e_37 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第十六条（节选）　开采法律、行政法规规定由国务院地质矿产主管部门审批并颁发采矿许可证以外的下列矿产资源，由省人民政府地质矿产主管部门审批并颁发采矿许可证：（一）可供开采的储量规模为中型以上的矿产资源；（二）国务院地质矿产主管部门授权审批并颁发采矿许可证的矿产资源；（三）矿区跨设区的市级行政区域的；（四）省人民政府规定的其他矿产资源。
连续编号分项核对·列举事项的分项归属
-/
def check_f909db27834b_16 : Rule :=
  ⟨"开采法律、行政法规规定由国务院地质矿产主管部门审批并颁发采矿许可证以外的下列矿产资源，由省人民政府地质矿产主管部门审批并颁发采矿许可证：", .candidate, ["可供开采的储量规模为中型以上的矿产资源", "国务院地质矿产主管部门授权审批并颁发采矿许可证的矿产资源", "矿区跨设区的市级行政区域的", "省人民政府规定的其他矿产资源"]⟩
theorem rule_f909db27834b_16 (e : Evidence) :
    confirmed check_f909db27834b_16 e = true ↔ e.sameCase = true ∧ e.common check_f909db27834b_16.head = .yes ∧
      (∃ s ∈ check_f909db27834b_16.items, matched check_f909db27834b_16 e s = true) ∧
      (requiresAll check_f909db27834b_16.mode = true → ∀ s ∈ check_f909db27834b_16.items, accounted check_f909db27834b_16 e s = true) :=
  confirmed_iff check_f909db27834b_16 e
set_option maxRecDepth 4096 in
example : tests check_f909db27834b_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第十七条（节选）　开采法律、行政法规规定由国务院和省人民政府地质矿产主管部门审批并颁发采矿许可证以外的下列矿产资源，由自治州、设区的市人民政府地质矿产主管部门审批并颁发采矿许可证：（一）省人民政府地质矿产主管部门授权审批并颁发采矿许可证的矿产资源；（二）可供开采的储量规模为小型的矿产资源；（三）矿区跨县级行政区域的。
连续编号分项核对·列举事项的分项归属
-/
def check_f909db27834b_17 : Rule :=
  ⟨"开采法律、行政法规规定由国务院和省人民政府地质矿产主管部门审批并颁发采矿许可证以外的下列矿产资源，由自治州、设区的市人民政府地质矿产主管部门审批并颁发采矿许可证：", .candidate, ["省人民政府地质矿产主管部门授权审批并颁发采矿许可证的矿产资源", "可供开采的储量规模为小型的矿产资源", "矿区跨县级行政区域的"]⟩
theorem rule_f909db27834b_17 (e : Evidence) :
    confirmed check_f909db27834b_17 e = true ↔ e.sameCase = true ∧ e.common check_f909db27834b_17.head = .yes ∧
      (∃ s ∈ check_f909db27834b_17.items, matched check_f909db27834b_17 e s = true) ∧
      (requiresAll check_f909db27834b_17.mode = true → ∀ s ∈ check_f909db27834b_17.items, accounted check_f909db27834b_17 e s = true) :=
  confirmed_iff check_f909db27834b_17 e
set_option maxRecDepth 4096 in
example : tests check_f909db27834b_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第二十条（节选）　县级以上人民政府社会保险行政部门对下列事项履行监管职责：（一）有关单位和个人贯彻执行社会保险基金法律、法规、规章等情况；（二）社会保险基金收支、管理和投资运营等情况；（三）侵害社会保险基金行为的查处情况；（四）社会保险经办机构内控管理制度建立、执行情况以及履行稽核检查职责情况；（五）社会保险服务机构、合作银行履行协议情况；（六）与社会保险基金有关的提前退休审批、工伤认定（职业伤害确认）、劳动能力鉴定等情况；（七）其他依法应当履行监管职责的事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_6201debd981a_20 : Rule :=
  ⟨"县级以上人民政府社会保险行政部门对下列事项履行监管职责：", .role, ["有关单位和个人贯彻执行社会保险基金法律、法规、规章等情况", "社会保险基金收支、管理和投资运营等情况", "侵害社会保险基金行为的查处情况", "社会保险经办机构内控管理制度建立、执行情况以及履行稽核检查职责情况", "社会保险服务机构、合作银行履行协议情况", "与社会保险基金有关的提前退休审批、工伤认定（职业伤害确认）、劳动能力鉴定等情况", "其他依法应当履行监管职责的事项"]⟩
theorem rule_6201debd981a_20 (e : Evidence) :
    confirmed check_6201debd981a_20 e = true ↔ e.sameCase = true ∧ e.common check_6201debd981a_20.head = .yes ∧
      (∃ s ∈ check_6201debd981a_20.items, matched check_6201debd981a_20 e s = true) ∧
      (requiresAll check_6201debd981a_20.mode = true → ∀ s ∈ check_6201debd981a_20.items, accounted check_6201debd981a_20 e s = true) :=
  confirmed_iff check_6201debd981a_20 e
set_option maxRecDepth 4096 in
example : tests check_6201debd981a_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第七条（节选）　县级以上社会治安综合治理主管部门，乡、镇、街道社会治安综合治理领导小组，组织、指导、协调本地区社会治安综合治理工作，其主要职责：（一）宣传贯彻有关社会治安综合治理的法律、法规和政策；（二）贯彻执行同级人民政府和上级社会治安综合治理主管部门的决定，根据本地区的社会治安情况作出部署，并督促实施；（三）研究社会治安综合治理工作中的重大问题，提出解决意见；（四）总结推广社会治安综合治理的经验，决定本地区社会治安综合治理工作的表彰、批评事项；（五）向人民政府或者有关主管部门、单位提出奖惩建议；（六）办理本辖区内社会治安综合治理的其他事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_786122e6c2d3_7 : Rule :=
  ⟨"县级以上社会治安综合治理主管部门，乡、镇、街道社会治安综合治理领导小组，组织、指导、协调本地区社会治安综合治理工作，其主要职责：", .role, ["宣传贯彻有关社会治安综合治理的法律、法规和政策", "贯彻执行同级人民政府和上级社会治安综合治理主管部门的决定，根据本地区的社会治安情况作出部署，并督促实施", "研究社会治安综合治理工作中的重大问题，提出解决意见", "总结推广社会治安综合治理的经验，决定本地区社会治安综合治理工作的表彰、批评事项", "向人民政府或者有关主管部门、单位提出奖惩建议", "办理本辖区内社会治安综合治理的其他事项"]⟩
theorem rule_786122e6c2d3_7 (e : Evidence) :
    confirmed check_786122e6c2d3_7 e = true ↔ e.sameCase = true ∧ e.common check_786122e6c2d3_7.head = .yes ∧
      (∃ s ∈ check_786122e6c2d3_7.items, matched check_786122e6c2d3_7 e s = true) ∧
      (requiresAll check_786122e6c2d3_7.mode = true → ∀ s ∈ check_786122e6c2d3_7.items, accounted check_786122e6c2d3_7 e s = true) :=
  confirmed_iff check_786122e6c2d3_7 e
set_option maxRecDepth 4096 in
example : tests check_786122e6c2d3_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第二十七条（节选）　在社会治安综合治理工作中取得下列显著成绩的单位和个人，由人民政府、社会治安综合治理主管部门或者有关主管部门给予表彰、奖励：（一）落实社会治安综合治理目标管理责任制成绩突出，社会治安秩序良好的；（二）刑事案件、治安案件、重大治安灾害事故明显减少，预防、控制、查破重大刑事案件有显著成效的；（三）同违法犯罪行为作斗争表现突出或者举报、揭发犯罪有重大立功表现的；（四）在社会治安综合治理工作中有其他突出成绩的。
连续编号分项核对·列举事项的分项归属
-/
def check_786122e6c2d3_27 : Rule :=
  ⟨"在社会治安综合治理工作中取得下列显著成绩的单位和个人，由人民政府、社会治安综合治理主管部门或者有关主管部门给予表彰、奖励：", .candidate, ["落实社会治安综合治理目标管理责任制成绩突出，社会治安秩序良好的", "刑事案件、治安案件、重大治安灾害事故明显减少，预防、控制、查破重大刑事案件有显著成效的", "同违法犯罪行为作斗争表现突出或者举报、揭发犯罪有重大立功表现的", "在社会治安综合治理工作中有其他突出成绩的"]⟩
theorem rule_786122e6c2d3_27 (e : Evidence) :
    confirmed check_786122e6c2d3_27 e = true ↔ e.sameCase = true ∧ e.common check_786122e6c2d3_27.head = .yes ∧
      (∃ s ∈ check_786122e6c2d3_27.items, matched check_786122e6c2d3_27 e s = true) ∧
      (requiresAll check_786122e6c2d3_27.mode = true → ∀ s ∈ check_786122e6c2d3_27.items, accounted check_786122e6c2d3_27 e s = true) :=
  confirmed_iff check_786122e6c2d3_27 e
set_option maxRecDepth 4096 in
example : tests check_786122e6c2d3_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第二十一条（节选）　行政执法机关和行政执法人员依法对当事人作出行政处罚或者采取行政强制措施时，应当告知当事人享有下列权利：（一）陈述权、申辩权；（二）依法要求举行听证；（三）依法申请行政复议或者提起行政诉讼以及复议、诉讼的时限和地点；（四）因违法给予行政处罚或者行政强制受到损害可以依法要求赔偿。
连续编号分项核对·列举事项的分项归属
-/
def check_012111d661a3_21 : Rule :=
  ⟨"行政执法机关和行政执法人员依法对当事人作出行政处罚或者采取行政强制措施时，应当告知当事人享有下列权利：", .candidate, ["陈述权、申辩权", "依法要求举行听证", "依法申请行政复议或者提起行政诉讼以及复议、诉讼的时限和地点", "因违法给予行政处罚或者行政强制受到损害可以依法要求赔偿"]⟩
theorem rule_012111d661a3_21 (e : Evidence) :
    confirmed check_012111d661a3_21 e = true ↔ e.sameCase = true ∧ e.common check_012111d661a3_21.head = .yes ∧
      (∃ s ∈ check_012111d661a3_21.items, matched check_012111d661a3_21 e s = true) ∧
      (requiresAll check_012111d661a3_21.mode = true → ∀ s ∈ check_012111d661a3_21.items, accounted check_012111d661a3_21 e s = true) :=
  confirmed_iff check_012111d661a3_21 e
set_option maxRecDepth 4096 in
example : tests check_012111d661a3_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第五条（节选）　不负有法定职责、法定义务或者约定义务的人员，为了保护国家利益、公共利益或者他人人身、财产安全，依法实施的下列行为，应当确认为见义勇为：（一）制止正在实施违法犯罪的行为；（二）抓获或者协助有关机关追捕逃犯或者犯罪嫌疑人的行为；（三）抢险、救灾、救人的行为；（四）应当确认为见义勇为的其他行为。
连续编号分项核对·列举事项的分项归属
-/
def check_8e02ce192b2c_5 : Rule :=
  ⟨"不负有法定职责、法定义务或者约定义务的人员，为了保护国家利益、公共利益或者他人人身、财产安全，依法实施的下列行为，应当确认为见义勇为：", .candidate, ["制止正在实施违法犯罪的行为", "抓获或者协助有关机关追捕逃犯或者犯罪嫌疑人的行为", "抢险、救灾、救人的行为", "应当确认为见义勇为的其他行为"]⟩
theorem rule_8e02ce192b2c_5 (e : Evidence) :
    confirmed check_8e02ce192b2c_5 e = true ↔ e.sameCase = true ∧ e.common check_8e02ce192b2c_5.head = .yes ∧
      (∃ s ∈ check_8e02ce192b2c_5.items, matched check_8e02ce192b2c_5 e s = true) ∧
      (requiresAll check_8e02ce192b2c_5.mode = true → ∀ s ∈ check_8e02ce192b2c_5.items, accounted check_8e02ce192b2c_5 e s = true) :=
  confirmed_iff check_8e02ce192b2c_5 e
set_option maxRecDepth 4096 in
example : tests check_8e02ce192b2c_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第十五条（节选）　因见义勇为负伤、致残、死亡的人员，其医疗、抚恤等费用按照下列办法解决：（一）见义勇为人员参加工伤保险并符合工伤保险规定情形的，享受工伤保险待遇；（二）见义勇为人员的工作单位应当参加而没有参加工伤保险或者按照规定不参加工伤保险但符合工伤保险规定情形的，由工作单位按照工伤保险待遇规定支付；（三）见义勇为人员无工作单位或者有工作单位但不符合工伤保险规定情形的，由综治机构按照工伤保险待遇规定从见义勇为奖励和保护专项资金或者基金中支付。
连续编号分项核对·列举事项的分项归属
-/
def check_8e02ce192b2c_15 : Rule :=
  ⟨"因见义勇为负伤、致残、死亡的人员，其医疗、抚恤等费用按照下列办法解决：", .candidate, ["见义勇为人员参加工伤保险并符合工伤保险规定情形的，享受工伤保险待遇", "见义勇为人员的工作单位应当参加而没有参加工伤保险或者按照规定不参加工伤保险但符合工伤保险规定情形的，由工作单位按照工伤保险待遇规定支付", "见义勇为人员无工作单位或者有工作单位但不符合工伤保险规定情形的，由综治机构按照工伤保险待遇规定从见义勇为奖励和保护专项资金或者基金中支付"]⟩
theorem rule_8e02ce192b2c_15 (e : Evidence) :
    confirmed check_8e02ce192b2c_15 e = true ↔ e.sameCase = true ∧ e.common check_8e02ce192b2c_15.head = .yes ∧
      (∃ s ∈ check_8e02ce192b2c_15.items, matched check_8e02ce192b2c_15 e s = true) ∧
      (requiresAll check_8e02ce192b2c_15.mode = true → ∀ s ∈ check_8e02ce192b2c_15.items, accounted check_8e02ce192b2c_15 e s = true) :=
  confirmed_iff check_8e02ce192b2c_15 e
set_option maxRecDepth 4096 in
example : tests check_8e02ce192b2c_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第十一条（节选）　警务辅助人员享有下列权利：（一）获得履行职责必需的工作条件；（二）依法获得工作报酬，享受福利和社会保险待遇；（三）参加岗位所需业务知识、技能的培训；（四）对所在单位的工作提出意见和建议；（五）依法提出申诉和控告；（六）依法解除劳动关系；（七）法律、法规规定和合同约定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_59148009aa74_11 : Rule :=
  ⟨"警务辅助人员享有下列权利：", .candidate, ["获得履行职责必需的工作条件", "依法获得工作报酬，享受福利和社会保险待遇", "参加岗位所需业务知识、技能的培训", "对所在单位的工作提出意见和建议", "依法提出申诉和控告", "依法解除劳动关系", "法律、法规规定和合同约定的其他权利"]⟩
theorem rule_59148009aa74_11 (e : Evidence) :
    confirmed check_59148009aa74_11 e = true ↔ e.sameCase = true ∧ e.common check_59148009aa74_11.head = .yes ∧
      (∃ s ∈ check_59148009aa74_11.items, matched check_59148009aa74_11 e s = true) ∧
      (requiresAll check_59148009aa74_11.mode = true → ∀ s ∈ check_59148009aa74_11.items, accounted check_59148009aa74_11 e s = true) :=
  confirmed_iff check_59148009aa74_11 e
set_option maxRecDepth 4096 in
example : tests check_59148009aa74_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第十五条（节选）　警务辅助人员应当履行下列义务：（一）遵守法律、法规;（二）服从公安机关管理和指挥；（三）忠于职守，文明履职；（四）廉洁奉公，不徇私情；（五）保守国家秘密和警务工作秘密；（六）法律、法规规定和合同约定的其他义务。
连续编号分项核对·逐项要求的履行记录
-/
def check_59148009aa74_15 : Rule :=
  ⟨"警务辅助人员应当履行下列义务：", .duty, ["遵守法律、法规", "服从公安机关管理和指挥", "忠于职守，文明履职", "廉洁奉公，不徇私情", "保守国家秘密和警务工作秘密", "法律、法规规定和合同约定的其他义务"]⟩
theorem rule_59148009aa74_15 (e : Evidence) :
    confirmed check_59148009aa74_15 e = true ↔ e.sameCase = true ∧ e.common check_59148009aa74_15.head = .yes ∧
      (∃ s ∈ check_59148009aa74_15.items, matched check_59148009aa74_15 e s = true) ∧
      (requiresAll check_59148009aa74_15.mode = true → ∀ s ∈ check_59148009aa74_15.items, accounted check_59148009aa74_15 e s = true) :=
  confirmed_iff check_59148009aa74_15 e
set_option maxRecDepth 4096 in
example : tests check_59148009aa74_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第四十二条（节选）　邮政管理部门依法履行监督管理职责，可以采取下列监督检查措施：（一）进入邮政企业、快递企业或者涉嫌发生违反邮政法律、法规活动的其他场所实施现场检查；（二）向有关单位和个人了解有关情况；（三）查阅、复制有关文件、资料、凭证；（四）经邮政管理部门负责人批准，查封与违反邮政法律活动有关的场所，扣押用于违反邮政法律活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查。
连续编号分项核对·列举事项的分项归属
-/
def check_02f218506635_42 : Rule :=
  ⟨"邮政管理部门依法履行监督管理职责，可以采取下列监督检查措施：", .candidate, ["进入邮政企业、快递企业或者涉嫌发生违反邮政法律、法规活动的其他场所实施现场检查", "向有关单位和个人了解有关情况", "查阅、复制有关文件、资料、凭证", "经邮政管理部门负责人批准，查封与违反邮政法律活动有关的场所，扣押用于违反邮政法律活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查"]⟩
theorem rule_02f218506635_42 (e : Evidence) :
    confirmed check_02f218506635_42 e = true ↔ e.sameCase = true ∧ e.common check_02f218506635_42.head = .yes ∧
      (∃ s ∈ check_02f218506635_42.items, matched check_02f218506635_42 e s = true) ∧
      (requiresAll check_02f218506635_42.mode = true → ∀ s ∈ check_02f218506635_42.items, accounted check_02f218506635_42 e s = true) :=
  confirmed_iff check_02f218506635_42 e
set_option maxRecDepth 4096 in
example : tests check_02f218506635_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第三条（节选）　本条例所称野生动植物包括：（一）国家重点保护的野生动物（一级保护野生动物和二级保护野生动物）；（二）有重要生态、科学、社会价值的陆生野生动物；（三）省重点保护野生动物。
连续编号分项核对·列举事项的分项归属
-/
def check_34c58cabc6c3_3 : Rule :=
  ⟨"本条例所称野生动植物包括：", .candidate, ["国家重点保护的野生动物（一级保护野生动物和二级保护野生动物）", "有重要生态、科学、社会价值的陆生野生动物", "省重点保护野生动物"]⟩
theorem rule_34c58cabc6c3_3 (e : Evidence) :
    confirmed check_34c58cabc6c3_3 e = true ↔ e.sameCase = true ∧ e.common check_34c58cabc6c3_3.head = .yes ∧
      (∃ s ∈ check_34c58cabc6c3_3.items, matched check_34c58cabc6c3_3 e s = true) ∧
      (requiresAll check_34c58cabc6c3_3.mode = true → ∀ s ∈ check_34c58cabc6c3_3.items, accounted check_34c58cabc6c3_3 e s = true) :=
  confirmed_iff check_34c58cabc6c3_3 e
set_option maxRecDepth 4096 in
example : tests check_34c58cabc6c3_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第十二条（节选）　自创区实行下列科技计划管理模式：（一）围绕产业链、创新链等关键领域遴选重大科研项目，面向全球招标攻关团队或者购买符合条件的科技成果；（二）实行重大科研项目经理人制度，由项目经理人承担重大科技项目组织实施、跟踪评估、财务监管等工作。
连续编号分项核对·列举事项的分项归属
-/
def check_92f6502760a3_12 : Rule :=
  ⟨"自创区实行下列科技计划管理模式：", .candidate, ["围绕产业链、创新链等关键领域遴选重大科研项目，面向全球招标攻关团队或者购买符合条件的科技成果", "实行重大科研项目经理人制度，由项目经理人承担重大科技项目组织实施、跟踪评估、财务监管等工作"]⟩
theorem rule_92f6502760a3_12 (e : Evidence) :
    confirmed check_92f6502760a3_12 e = true ↔ e.sameCase = true ∧ e.common check_92f6502760a3_12.head = .yes ∧
      (∃ s ∈ check_92f6502760a3_12.items, matched check_92f6502760a3_12 e s = true) ∧
      (requiresAll check_92f6502760a3_12.mode = true → ∀ s ∈ check_92f6502760a3_12.items, accounted check_92f6502760a3_12 e s = true) :=
  confirmed_iff check_92f6502760a3_12 e
set_option maxRecDepth 4096 in
example : tests check_92f6502760a3_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第十六条（节选）　在绿心禁止下列行为：（一）违反规划和审批程序进行建设；（二）毁林开垦或者毁林采石、采砂、采土以及其他毁坏林木和林地的行为；（三）森林防火期，在森林防火区内擅自野外用火；（四）非法猎捕野生动物；（五）侵占、填堵（埋）河道、湖泊、水库、渠道、山塘；（六）在河道内擅自采砂；（七）开采除居民自用的矿泉水、地热以外矿产资源；（八）在水域上经营餐饮；（九）在河湖、水库围栏围网（含网箱）养殖、投肥投饵养殖；（十）随意倾倒、抛撒、堆放、焚烧生活垃圾或者随意倾倒、抛撒、堆放、填埋建筑垃圾；（十一）不符合环保要求的畜禽规模养殖；（十二）用水泥、石材等新建永久性墓冢；（十三）损坏或者擅自移动绿心保护标志；（十四）其他破坏绿心生态和污染绿心环境的违法行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_a82c2c0dc2e1_16 : Rule :=
  ⟨"在绿心禁止下列行为：", .prohibited, ["违反规划和审批程序进行建设", "毁林开垦或者毁林采石、采砂、采土以及其他毁坏林木和林地的行为", "森林防火期，在森林防火区内擅自野外用火", "非法猎捕野生动物", "侵占、填堵（埋）河道、湖泊、水库、渠道、山塘", "在河道内擅自采砂", "开采除居民自用的矿泉水、地热以外矿产资源", "在水域上经营餐饮", "在河湖、水库围栏围网（含网箱）养殖、投肥投饵养殖", "随意倾倒、抛撒、堆放、焚烧生活垃圾或者随意倾倒、抛撒、堆放、填埋建筑垃圾", "不符合环保要求的畜禽规模养殖", "用水泥、石材等新建永久性墓冢", "损坏或者擅自移动绿心保护标志", "其他破坏绿心生态和污染绿心环境的违法行为"]⟩
theorem rule_a82c2c0dc2e1_16 (e : Evidence) :
    confirmed check_a82c2c0dc2e1_16 e = true ↔ e.sameCase = true ∧ e.common check_a82c2c0dc2e1_16.head = .yes ∧
      (∃ s ∈ check_a82c2c0dc2e1_16.items, matched check_a82c2c0dc2e1_16 e s = true) ∧
      (requiresAll check_a82c2c0dc2e1_16.mode = true → ∀ s ∈ check_a82c2c0dc2e1_16.items, accounted check_a82c2c0dc2e1_16 e s = true) :=
  confirmed_iff check_a82c2c0dc2e1_16 e
set_option maxRecDepth 4096 in
example : tests check_a82c2c0dc2e1_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第三条（节选）　具体包括：（一）行政事业性收费收入；（二）政府性基金收入；（三）罚没收入；（四）国有资源（资产）有偿使用收入；（五）国有资本收益；（六）彩票公益金收入；（七）以政府名义接受的捐赠收入；（八）政府收入的利息收入；（九）其他非税收入。
连续编号分项核对·列举事项的分项归属
-/
def check_a3755dbfc8d0_3 : Rule :=
  ⟨"具体包括：", .candidate, ["行政事业性收费收入", "政府性基金收入", "罚没收入", "国有资源（资产）有偿使用收入", "国有资本收益", "彩票公益金收入", "以政府名义接受的捐赠收入", "政府收入的利息收入", "其他非税收入"]⟩
theorem rule_a3755dbfc8d0_3 (e : Evidence) :
    confirmed check_a3755dbfc8d0_3 e = true ↔ e.sameCase = true ∧ e.common check_a3755dbfc8d0_3.head = .yes ∧
      (∃ s ∈ check_a3755dbfc8d0_3.items, matched check_a3755dbfc8d0_3 e s = true) ∧
      (requiresAll check_a3755dbfc8d0_3.mode = true → ∀ s ∈ check_a3755dbfc8d0_3.items, accounted check_a3755dbfc8d0_3 e s = true) :=
  confirmed_iff check_a3755dbfc8d0_3 e
set_option maxRecDepth 4096 in
example : tests check_a3755dbfc8d0_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
