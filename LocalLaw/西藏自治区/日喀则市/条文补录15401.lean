import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第八条（节选）　执法检查选题根据有关法律的规定和下列途径反映的问题确定：（一）市人大常委会在行使职权过程中发现的法律、法规实施中存在的突出问题；（二）市人民代表大会代表对市人民政府、市监察委员会、市中级人民法院和市人民检察院工作提出的建议、批评和意见集中反映涉及法律、法规实施的问题；（三）市人大常委会组成人员提出的有关实施法律、法规比较集中的问题；（四）市人民代表大会专门委员会、市人大常委会工作机构在调查研究中发现法律、法规实施中存在的突出问题；（五）人民来信来访集中反映有关法律、法规执行中存在的问题；（六）社会普遍关注的有关法律、法规实施的其他问题。
连续编号分项核对·列举事项的分项归属
-/
def check_a497df2b440f_8 : Rule :=
  ⟨"执法检查选题根据有关法律的规定和下列途径反映的问题确定：", .candidate, ["市人大常委会在行使职权过程中发现的法律、法规实施中存在的突出问题", "市人民代表大会代表对市人民政府、市监察委员会、市中级人民法院和市人民检察院工作提出的建议、批评和意见集中反映涉及法律、法规实施的问题", "市人大常委会组成人员提出的有关实施法律、法规比较集中的问题", "市人民代表大会专门委员会、市人大常委会工作机构在调查研究中发现法律、法规实施中存在的突出问题", "人民来信来访集中反映有关法律、法规执行中存在的问题", "社会普遍关注的有关法律、法规实施的其他问题"]⟩
theorem rule_a497df2b440f_8 (e : Evidence) :
    confirmed check_a497df2b440f_8 e = true ↔ e.sameCase = true ∧ e.common check_a497df2b440f_8.head = .yes ∧
      (∃ s ∈ check_a497df2b440f_8.items, matched check_a497df2b440f_8 e s = true) ∧
      (requiresAll check_a497df2b440f_8.mode = true → ∀ s ∈ check_a497df2b440f_8.items, accounted check_a497df2b440f_8 e s = true) :=
  confirmed_iff check_a497df2b440f_8 e
set_option maxRecDepth 4096 in
example : tests check_a497df2b440f_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第三十一条（节选）　在城市、镇规划区内实施下列建设工程的单位和个人，应当向所在地城乡规划主管部门申请办理建设工程规划许可证：（一）新建、扩建、改建、翻建建（构）筑物及其沿城市道路的外立面改造工程；（二）城市道路、广场、桥梁、停车场、机场、铁路、公路及其附属设施等交通设施工程；（三）城市供水、排水、供电、供气、通信等市政设施工程；（四）城市公园、绿地等园林绿化设施工程；（五）城市雕塑、大中型户外广告、灯光设施工程；（六）防震、防洪、消防、人防等防灾工程；（七）法律法规规定的其他建设工程。
连续编号分项核对·列举事项的分项归属
-/
def check_0ad143170747_31 : Rule :=
  ⟨"在城市、镇规划区内实施下列建设工程的单位和个人，应当向所在地城乡规划主管部门申请办理建设工程规划许可证：", .candidate, ["新建、扩建、改建、翻建建（构）筑物及其沿城市道路的外立面改造工程", "城市道路、广场、桥梁、停车场、机场、铁路、公路及其附属设施等交通设施工程", "城市供水、排水、供电、供气、通信等市政设施工程", "城市公园、绿地等园林绿化设施工程", "城市雕塑、大中型户外广告、灯光设施工程", "防震、防洪、消防、人防等防灾工程", "法律法规规定的其他建设工程"]⟩
theorem rule_0ad143170747_31 (e : Evidence) :
    confirmed check_0ad143170747_31 e = true ↔ e.sameCase = true ∧ e.common check_0ad143170747_31.head = .yes ∧
      (∃ s ∈ check_0ad143170747_31.items, matched check_0ad143170747_31 e s = true) ∧
      (requiresAll check_0ad143170747_31.mode = true → ∀ s ∈ check_0ad143170747_31.items, accounted check_0ad143170747_31 e s = true) :=
  confirmed_iff check_0ad143170747_31 e
set_option maxRecDepth 4096 in
example : tests check_0ad143170747_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第十九条（节选）　城市市容和环境卫生责任区的责任人按照下列规定确定：（一）城市广场、道路、桥梁、人行天桥、人行地下通道及其附属设施由管理单位和清扫作业单位负责；（二）城市绿地由养护单位负责；（三）河道、水渠、水库以及附属范围，由管理单位负责；（四）机关、团体、院校和企事业单位的责任区域，由本单位负责；（五）旅游景区、公园由经营单位或者管理单位负责；（六）居住区街巷由街道办事处或者乡（镇）人民政府负责；（七）住宅小区实行物业管理的，由物业管理单位负责，没有物业管理单位的由产权人负责；（八）农贸市场、展览展销等场所，由管理单位负责；（九）报刊亭、警务亭等由管理单位或者使用单位负责；（十）工程建设用地尚未施工的，由建设单位负责；（十一）建设工地的施工现场由施工单位负责；（十二）责任人不明确的，由所在地城市管理主管部门确定。
连续编号分项核对·列举事项的分项归属
-/
def check_1dd3474418d0_19 : Rule :=
  ⟨"城市市容和环境卫生责任区的责任人按照下列规定确定：", .candidate, ["城市广场、道路、桥梁、人行天桥、人行地下通道及其附属设施由管理单位和清扫作业单位负责", "城市绿地由养护单位负责", "河道、水渠、水库以及附属范围，由管理单位负责", "机关、团体、院校和企事业单位的责任区域，由本单位负责", "旅游景区、公园由经营单位或者管理单位负责", "居住区街巷由街道办事处或者乡（镇）人民政府负责", "住宅小区实行物业管理的，由物业管理单位负责，没有物业管理单位的由产权人负责", "农贸市场、展览展销等场所，由管理单位负责", "报刊亭、警务亭等由管理单位或者使用单位负责", "工程建设用地尚未施工的，由建设单位负责", "建设工地的施工现场由施工单位负责", "责任人不明确的，由所在地城市管理主管部门确定"]⟩
theorem rule_1dd3474418d0_19 (e : Evidence) :
    confirmed check_1dd3474418d0_19 e = true ↔ e.sameCase = true ∧ e.common check_1dd3474418d0_19.head = .yes ∧
      (∃ s ∈ check_1dd3474418d0_19.items, matched check_1dd3474418d0_19 e s = true) ∧
      (requiresAll check_1dd3474418d0_19.mode = true → ∀ s ∈ check_1dd3474418d0_19.items, accounted check_1dd3474418d0_19 e s = true) :=
  confirmed_iff check_1dd3474418d0_19 e
set_option maxRecDepth 4096 in
example : tests check_1dd3474418d0_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第四十五条（节选）　城市管理主管部门根据国家有关规定集中行使下列行政处罚权：（一）城市市政公用设施、市容市貌、环境卫生、城市绿化、城市生活垃圾、城市建筑垃圾法律法规规章规定的相关行政处罚权；（二）社会生活噪声污染、建筑施工噪声污染、建筑施工扬尘污染、餐饮服务业油烟污染、露天烧烤污染、焚烧沥青塑料垃圾等烟尘和恶臭污染、露天焚烧秸秆落叶等烟尘污染等行为的行政处罚权；（三）向城市河道、湖泊内倾倒废物和垃圾的行政处罚权；（四）法律法规规章规定的其他行政处罚权。
连续编号分项核对·列举事项的分项归属
-/
def check_1dd3474418d0_45 : Rule :=
  ⟨"城市管理主管部门根据国家有关规定集中行使下列行政处罚权：", .candidate, ["城市市政公用设施、市容市貌、环境卫生、城市绿化、城市生活垃圾、城市建筑垃圾法律法规规章规定的相关行政处罚权", "社会生活噪声污染、建筑施工噪声污染、建筑施工扬尘污染、餐饮服务业油烟污染、露天烧烤污染、焚烧沥青塑料垃圾等烟尘和恶臭污染、露天焚烧秸秆落叶等烟尘污染等行为的行政处罚权", "向城市河道、湖泊内倾倒废物和垃圾的行政处罚权", "法律法规规章规定的其他行政处罚权"]⟩
theorem rule_1dd3474418d0_45 (e : Evidence) :
    confirmed check_1dd3474418d0_45 e = true ↔ e.sameCase = true ∧ e.common check_1dd3474418d0_45.head = .yes ∧
      (∃ s ∈ check_1dd3474418d0_45.items, matched check_1dd3474418d0_45 e s = true) ∧
      (requiresAll check_1dd3474418d0_45.mode = true → ∀ s ∈ check_1dd3474418d0_45.items, accounted check_1dd3474418d0_45 e s = true) :=
  confirmed_iff check_1dd3474418d0_45 e
set_option maxRecDepth 4096 in
example : tests check_1dd3474418d0_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第二十四条（节选）　城镇排水与污水处理设施的日常养护、维修及其相关责任，按照下列规定划分：（一）公共排水设施验收合格后，移交城市管理部门负责；（二）公共排水设施及城市道路、桥涵工程配套建设的公共排水设施在正式移交前，由建设单位负责；（三）自建排水与污水设施由产权所有者负责；（四）住宅区建筑红线内的排水设施，实行物业管理的，应当由物业服务企业负责。
连续编号分项核对·列举事项的分项归属
-/
def check_923ae85274b8_24 : Rule :=
  ⟨"城镇排水与污水处理设施的日常养护、维修及其相关责任，按照下列规定划分：", .candidate, ["公共排水设施验收合格后，移交城市管理部门负责", "公共排水设施及城市道路、桥涵工程配套建设的公共排水设施在正式移交前，由建设单位负责", "自建排水与污水设施由产权所有者负责", "住宅区建筑红线内的排水设施，实行物业管理的，应当由物业服务企业负责"]⟩
theorem rule_923ae85274b8_24 (e : Evidence) :
    confirmed check_923ae85274b8_24 e = true ↔ e.sameCase = true ∧ e.common check_923ae85274b8_24.head = .yes ∧
      (∃ s ∈ check_923ae85274b8_24.items, matched check_923ae85274b8_24 e s = true) ∧
      (requiresAll check_923ae85274b8_24.mode = true → ∀ s ∈ check_923ae85274b8_24.items, accounted check_923ae85274b8_24 e s = true) :=
  confirmed_iff check_923ae85274b8_24 e
set_option maxRecDepth 4096 in
example : tests check_923ae85274b8_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第十三条（节选）　维护公共环境，遵守下列规定：（一）不得随地吐痰、便溺，不得乱扔烟头、塑料袋、果皮纸屑等垃圾；（二）不得采摘、折损公园、景区等公共区域的花果、树木，不得践踏公共草坪；（三）不得向江河、湖泊、水库、地热水、冰川等水体丢弃废弃物和排放污水；（四）不得非法捕杀野生动物，不得非法食用、买卖野生动物及其制品；（五）其他维护公共环境的文明行为规定。
连续编号分项核对·列举事项的分项归属
-/
def check_70d7f58dc077_13 : Rule :=
  ⟨"维护公共环境，遵守下列规定：", .candidate, ["不得随地吐痰、便溺，不得乱扔烟头、塑料袋、果皮纸屑等垃圾", "不得采摘、折损公园、景区等公共区域的花果、树木，不得践踏公共草坪", "不得向江河、湖泊、水库、地热水、冰川等水体丢弃废弃物和排放污水", "不得非法捕杀野生动物，不得非法食用、买卖野生动物及其制品", "其他维护公共环境的文明行为规定"]⟩
theorem rule_70d7f58dc077_13 (e : Evidence) :
    confirmed check_70d7f58dc077_13 e = true ↔ e.sameCase = true ∧ e.common check_70d7f58dc077_13.head = .yes ∧
      (∃ s ∈ check_70d7f58dc077_13.items, matched check_70d7f58dc077_13 e s = true) ∧
      (requiresAll check_70d7f58dc077_13.mode = true → ∀ s ∈ check_70d7f58dc077_13.items, accounted check_70d7f58dc077_13 e s = true) :=
  confirmed_iff check_70d7f58dc077_13 e
set_option maxRecDepth 4096 in
example : tests check_70d7f58dc077_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第二十七条（节选）　市、县（区）人民政府及文化主管部门应当根据需要，采取下列措施，支持非物质文化遗产代表性项目的代表性传承人和代表性项目保护单位开展传承、传播活动：（一）提供必要的传承场所；（二）提供必要的经费资助其开展授徒、传艺、交流等活动；（三）支持其参与社会公益性活动；（四）资助有关技艺资料的整理、出版；（五）指导其依法保护享有的知识产权；（六）支持其开展传承、传播活动的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_42c965811658_27 : Rule :=
  ⟨"市、县（区）人民政府及文化主管部门应当根据需要，采取下列措施，支持非物质文化遗产代表性项目的代表性传承人和代表性项目保护单位开展传承、传播活动：", .candidate, ["提供必要的传承场所", "提供必要的经费资助其开展授徒、传艺、交流等活动", "支持其参与社会公益性活动", "资助有关技艺资料的整理、出版", "指导其依法保护享有的知识产权", "支持其开展传承、传播活动的其他措施"]⟩
theorem rule_42c965811658_27 (e : Evidence) :
    confirmed check_42c965811658_27 e = true ↔ e.sameCase = true ∧ e.common check_42c965811658_27.head = .yes ∧
      (∃ s ∈ check_42c965811658_27.items, matched check_42c965811658_27 e s = true) ∧
      (requiresAll check_42c965811658_27.mode = true → ∀ s ∈ check_42c965811658_27.items, accounted check_42c965811658_27 e s = true) :=
  confirmed_iff check_42c965811658_27 e
set_option maxRecDepth 4096 in
example : tests check_42c965811658_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
