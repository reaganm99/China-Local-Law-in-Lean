import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第四十五条（节选）　承办单位应当充分利用热线平台及数据成果，积极探索建立未诉先办机制，主动对接企业和群众需求，开展源头治理，采取下列措施，有效预防和化解矛盾纠纷：（一）分析诉求办理情况，改进工作薄弱环节；（二）专题研究诉求人集中反映、反复提出的诉求，制定措施予以解决；（三）研判重点地区、重点领域、重要时段和季节性、周期性问题，制定工作方案、应急预案，做好应对准备；（四）研究新业态、新领域问题，加强服务指导和监督管理。
连续编号分项核对·逐项要求的履行记录
-/
def check_1880feb9a82f_45 : Rule :=
  ⟨"承办单位应当充分利用热线平台及数据成果，积极探索建立未诉先办机制，主动对接企业和群众需求，开展源头治理，采取下列措施，有效预防和化解矛盾纠纷：", .duty, ["分析诉求办理情况，改进工作薄弱环节", "专题研究诉求人集中反映、反复提出的诉求，制定措施予以解决", "研判重点地区、重点领域、重要时段和季节性、周期性问题，制定工作方案、应急预案，做好应对准备", "研究新业态、新领域问题，加强服务指导和监督管理"]⟩
theorem rule_1880feb9a82f_45 (e : Evidence) :
    confirmed check_1880feb9a82f_45 e = true ↔ e.sameCase = true ∧ e.common check_1880feb9a82f_45.head = .yes ∧
      (∃ s ∈ check_1880feb9a82f_45.items, matched check_1880feb9a82f_45 e s = true) ∧
      (requiresAll check_1880feb9a82f_45.mode = true → ∀ s ∈ check_1880feb9a82f_45.items, accounted check_1880feb9a82f_45 e s = true) :=
  confirmed_iff check_1880feb9a82f_45 e
set_option maxRecDepth 4096 in
example : tests check_1880feb9a82f_45 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第五十二条（节选）　旅游者享有下列权利：（一）知悉旅游经营者提供的产品和服务的真实情况；（二）自主选择旅游经营者；（三）要求旅游经营者按照约定或者惯例提供质价相符的产品和服务；（四）自主决定是否接受旅游合同约定以外的服务；（五）自主决定是否购买旅游经营者推荐的旅游商品；（六）人格尊严、宗教信仰和民族风俗习惯受到尊重；（七）接受旅游经营者服务受到人身、财产损害时，要求及时救助，并依法获得赔偿；（八）老年人、残疾人、未成年人、现役军人和持有《河北省退役军人优待证》的退役军人、全日制在校学生等在旅游活动中依照法律、法规和有关规定享受便利和优惠；（九）对有关部门及其工作人员监督管理工作提出意见和建议，对违法行为进行检举、控告；（十）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_7d91180beef9_52 : Rule :=
  ⟨"旅游者享有下列权利：", .candidate, ["知悉旅游经营者提供的产品和服务的真实情况", "自主选择旅游经营者", "要求旅游经营者按照约定或者惯例提供质价相符的产品和服务", "自主决定是否接受旅游合同约定以外的服务", "自主决定是否购买旅游经营者推荐的旅游商品", "人格尊严、宗教信仰和民族风俗习惯受到尊重", "接受旅游经营者服务受到人身、财产损害时，要求及时救助，并依法获得赔偿", "老年人、残疾人、未成年人、现役军人和持有《河北省退役军人优待证》的退役军人、全日制在校学生等在旅游活动中依照法律、法规和有关规定享受便利和优惠", "对有关部门及其工作人员监督管理工作提出意见和建议，对违法行为进行检举、控告", "法律、法规规定的其他权利"]⟩
theorem rule_7d91180beef9_52 (e : Evidence) :
    confirmed check_7d91180beef9_52 e = true ↔ e.sameCase = true ∧ e.common check_7d91180beef9_52.head = .yes ∧
      (∃ s ∈ check_7d91180beef9_52.items, matched check_7d91180beef9_52 e s = true) ∧
      (requiresAll check_7d91180beef9_52.mode = true → ∀ s ∈ check_7d91180beef9_52.items, accounted check_7d91180beef9_52 e s = true) :=
  confirmed_iff check_7d91180beef9_52 e
set_option maxRecDepth 4096 in
example : tests check_7d91180beef9_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第六条（节选）　在地方立法权限内，市人大及其常委会可以就下列事项，制定地方性法规：（一）为执行法律、行政法规和省地方性法规的规定，需要根据本市的实际情况作出具体规定的事项；（二）根据法律、省地方性法规的授权应当作出具体规定的事项；（三）属于本市地方性事务需要制定法规的事项；（四）除只能由法律规定的事项外，国家尚未制定法律或者行政法规，根据本市实际，需要先行制定法规予以规范的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_f42f8f9dbd44_6 : Rule :=
  ⟨"在地方立法权限内，市人大及其常委会可以就下列事项，制定地方性法规：", .candidate, ["为执行法律、行政法规和省地方性法规的规定，需要根据本市的实际情况作出具体规定的事项", "根据法律、省地方性法规的授权应当作出具体规定的事项", "属于本市地方性事务需要制定法规的事项", "除只能由法律规定的事项外，国家尚未制定法律或者行政法规，根据本市实际，需要先行制定法规予以规范的事项"]⟩
theorem rule_f42f8f9dbd44_6 (e : Evidence) :
    confirmed check_f42f8f9dbd44_6 e = true ↔ e.sameCase = true ∧ e.common check_f42f8f9dbd44_6.head = .yes ∧
      (∃ s ∈ check_f42f8f9dbd44_6.items, matched check_f42f8f9dbd44_6 e s = true) ∧
      (requiresAll check_f42f8f9dbd44_6.mode = true → ∀ s ∈ check_f42f8f9dbd44_6.items, accounted check_f42f8f9dbd44_6 e s = true) :=
  confirmed_iff check_f42f8f9dbd44_6 e
set_option maxRecDepth 4096 in
example : tests check_f42f8f9dbd44_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第十九条（节选）　城市树木所有权按照下列规定确认：（一）园林、林业、水利、公路、铁路等单位在规定用地范围内种植和管理的树木，分别归该单位所有；（二）国家机关、社会团体、部队、企业、事业单位在规定用地范围内种植和管理的树木，分别归该单位所有；（三）居住区内的树木，使用财政资金投资种植和管理的归人民政府所有，由居民共同投资种植和管理的归该小区内居民共有；（四）单位自管公房区域内种植和管理的树木归房屋产权单位所有；（五）城市居民在自有产权庭院内种植的树木归个人所有。
连续编号分项核对·列举事项的分项归属
-/
def check_5a6112abb562_19 : Rule :=
  ⟨"城市树木所有权按照下列规定确认：", .candidate, ["园林、林业、水利、公路、铁路等单位在规定用地范围内种植和管理的树木，分别归该单位所有", "国家机关、社会团体、部队、企业、事业单位在规定用地范围内种植和管理的树木，分别归该单位所有", "居住区内的树木，使用财政资金投资种植和管理的归人民政府所有，由居民共同投资种植和管理的归该小区内居民共有", "单位自管公房区域内种植和管理的树木归房屋产权单位所有", "城市居民在自有产权庭院内种植的树木归个人所有"]⟩
theorem rule_5a6112abb562_19 (e : Evidence) :
    confirmed check_5a6112abb562_19 e = true ↔ e.sameCase = true ∧ e.common check_5a6112abb562_19.head = .yes ∧
      (∃ s ∈ check_5a6112abb562_19.items, matched check_5a6112abb562_19 e s = true) ∧
      (requiresAll check_5a6112abb562_19.mode = true → ∀ s ∈ check_5a6112abb562_19.items, accounted check_5a6112abb562_19 e s = true) :=
  confirmed_iff check_5a6112abb562_19 e
set_option maxRecDepth 4096 in
example : tests check_5a6112abb562_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第三十条（节选）　下列房地产不得抵押：（一）学校、幼儿园、医疗机构等为公益目的成立的非营利法人的教育设施、医疗卫生设施和其他公益设施；（二）依法公告列入征收范围的房地产；（三）列入文物保护的建筑物；（四）所有权、使用权不明或者有争议的房地产；（五）依法被查封、扣押、监管或者以其他形式限制抵押的房地产；（六）已经预售的商品房；（七）共有房地产未经其他共有人书面同意的；（八）法律、行政法规规定不得抵押的其他房地产。
连续编号分项核对·列举禁令的行为命中
-/
def check_988c0010ec3c_30 : Rule :=
  ⟨"下列房地产不得抵押：", .prohibited, ["学校、幼儿园、医疗机构等为公益目的成立的非营利法人的教育设施、医疗卫生设施和其他公益设施", "依法公告列入征收范围的房地产", "列入文物保护的建筑物", "所有权、使用权不明或者有争议的房地产", "依法被查封、扣押、监管或者以其他形式限制抵押的房地产", "已经预售的商品房", "共有房地产未经其他共有人书面同意的", "法律、行政法规规定不得抵押的其他房地产"]⟩
theorem rule_988c0010ec3c_30 (e : Evidence) :
    confirmed check_988c0010ec3c_30 e = true ↔ e.sameCase = true ∧ e.common check_988c0010ec3c_30.head = .yes ∧
      (∃ s ∈ check_988c0010ec3c_30.items, matched check_988c0010ec3c_30 e s = true) ∧
      (requiresAll check_988c0010ec3c_30.mode = true → ∀ s ∈ check_988c0010ec3c_30.items, accounted check_988c0010ec3c_30 e s = true) :=
  confirmed_iff check_988c0010ec3c_30 e
set_option maxRecDepth 4096 in
example : tests check_988c0010ec3c_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第二十四条（节选）　认定失信行为应当以下列具有法律效力的文书为依据：（一）生效的司法裁判文书、仲裁文书；（二）生效的行政处罚、行政裁决等行政行为决定文书；（三）法律、法规或者国家有关规定可以作为失信行为认定依据的其他文书。
连续编号分项核对·列举事项的分项归属
-/
def check_a34b40b41280_24 : Rule :=
  ⟨"认定失信行为应当以下列具有法律效力的文书为依据：", .candidate, ["生效的司法裁判文书、仲裁文书", "生效的行政处罚、行政裁决等行政行为决定文书", "法律、法规或者国家有关规定可以作为失信行为认定依据的其他文书"]⟩
theorem rule_a34b40b41280_24 (e : Evidence) :
    confirmed check_a34b40b41280_24 e = true ↔ e.sameCase = true ∧ e.common check_a34b40b41280_24.head = .yes ∧
      (∃ s ∈ check_a34b40b41280_24.items, matched check_a34b40b41280_24 e s = true) ∧
      (requiresAll check_a34b40b41280_24.mode = true → ∀ s ∈ check_a34b40b41280_24.items, accounted check_a34b40b41280_24 e s = true) :=
  confirmed_iff check_a34b40b41280_24 e
set_option maxRecDepth 4096 in
example : tests check_a34b40b41280_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第三十一条（节选）　本市失信惩戒措施补充清单确定的惩戒措施，应当限制在下列范围：（一）在行政管理和公共服务中，限制享受相关便利；（二）在本市财政性资金补助、创业扶持等政府优惠政策实施中，予以限制或者取消。
连续编号分项核对·列举事项的分项归属
-/
def check_a34b40b41280_31 : Rule :=
  ⟨"本市失信惩戒措施补充清单确定的惩戒措施，应当限制在下列范围：", .candidate, ["在行政管理和公共服务中，限制享受相关便利", "在本市财政性资金补助、创业扶持等政府优惠政策实施中，予以限制或者取消"]⟩
theorem rule_a34b40b41280_31 (e : Evidence) :
    confirmed check_a34b40b41280_31 e = true ↔ e.sameCase = true ∧ e.common check_a34b40b41280_31.head = .yes ∧
      (∃ s ∈ check_a34b40b41280_31.items, matched check_a34b40b41280_31 e s = true) ∧
      (requiresAll check_a34b40b41280_31.mode = true → ∀ s ∈ check_a34b40b41280_31.items, accounted check_a34b40b41280_31 e s = true) :=
  confirmed_iff check_a34b40b41280_31 e
set_option maxRecDepth 4096 in
example : tests check_a34b40b41280_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第三十七条（节选）　公安机关、人民检察院、人民法院在办理案件过程中发现存在下列情形之一的，可以对未成年人的家庭教育情况进行评估，并根据评估结果对未成年人的父母或者其他监护人提出改进家庭教育意见，必要时可责令其接受家庭教育指导：（一）因犯罪情节轻微被人民检察院作出不起诉决定，或者被人民检察院依法作出附条件不起诉决定的；（二）被依法追究刑事责任或者因未达到刑事责任年龄不予刑事处罚的；（三）未成年人遭受父母或者其他监护人侵害的；（四）应当接受家庭教育指导的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_81ba530044de_37 : Rule :=
  ⟨"公安机关、人民检察院、人民法院在办理案件过程中发现存在下列情形之一的，可以对未成年人的家庭教育情况进行评估，并根据评估结果对未成年人的父母或者其他监护人提出改进家庭教育意见，必要时可责令其接受家庭教育指导：", .reason, ["因犯罪情节轻微被人民检察院作出不起诉决定，或者被人民检察院依法作出附条件不起诉决定的", "被依法追究刑事责任或者因未达到刑事责任年龄不予刑事处罚的", "未成年人遭受父母或者其他监护人侵害的", "应当接受家庭教育指导的其他情形"]⟩
theorem rule_81ba530044de_37 (e : Evidence) :
    confirmed check_81ba530044de_37 e = true ↔ e.sameCase = true ∧ e.common check_81ba530044de_37.head = .yes ∧
      (∃ s ∈ check_81ba530044de_37.items, matched check_81ba530044de_37 e s = true) ∧
      (requiresAll check_81ba530044de_37.mode = true → ∀ s ∈ check_81ba530044de_37.items, accounted check_81ba530044de_37 e s = true) :=
  confirmed_iff check_81ba530044de_37 e
set_option maxRecDepth 4096 in
example : tests check_81ba530044de_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
