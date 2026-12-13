import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第五条（节选）　代表提出建议、批评和意见是执行代表职务，参加管理本自治区地方性事务*、*经济和文化事业、社会事务的一项重要工作。
法规适用、工作职责和服务内容
-/
-- 向有关机关提出所列事项系执行代表职务。第一项取「代表」这类主体或条件，第二项取「建议」这类对应事项。
def listedPair_0dc394c97bb9_5 (scope item : String) : Bool :=
  (["代表"] : List String).contains scope && (["建议", "批评", "意见"] : List String).contains item
theorem rule_0dc394c97bb9_5 (s i : String) :
    listedPair_0dc394c97bb9_5 s i = true ↔ s ∈ (["代表"] : List String) ∧ i ∈ (["建议", "批评", "意见"] : List String) := by
  simp only [listedPair_0dc394c97bb9_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0dc394c97bb9_5 "代表" "建议" = true := by decide
example : listedPair_0dc394c97bb9_5 "代表" "意见" = true := by decide
example : listedPair_0dc394c97bb9_5 "代表" "未列事项" = false := by decide
example : listedPair_0dc394c97bb9_5 "未列对象" "意见" = false := by decide

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第十五条（节选）　禁止利用体育经营项目和场所进行宣扬迷信邪说、淫秽色情和渲染恐怖暴力等危害群众身心健康的活动。
法规适用、工作职责和服务内容
-/
-- 禁止利用体育经营项目及场所开展的有害活动。第一项取「体育经营项目」这类主体或条件，第二项取「宣扬迷信邪说」这类对应事项。
def listedPair_97341722720b_15 (scope item : String) : Bool :=
  (["体育经营项目", "场所"] : List String).contains scope && (["宣扬迷信邪说", "淫秽色情", "渲染恐怖暴力"] : List String).contains item
theorem rule_97341722720b_15 (s i : String) :
    listedPair_97341722720b_15 s i = true ↔ s ∈ (["体育经营项目", "场所"] : List String) ∧ i ∈ (["宣扬迷信邪说", "淫秽色情", "渲染恐怖暴力"] : List String) := by
  simp only [listedPair_97341722720b_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_97341722720b_15 "体育经营项目" "宣扬迷信邪说" = true := by decide
example : listedPair_97341722720b_15 "场所" "渲染恐怖暴力" = true := by decide
example : listedPair_97341722720b_15 "体育经营项目" "未列事项" = false := by decide
example : listedPair_97341722720b_15 "未列对象" "渲染恐怖暴力" = false := by decide

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第十三条（节选）　加强农业社会化服务组织培育，支持其开展种苗繁育、鲜叶采摘、茶树修剪、病虫草害防控、农业投入品配送、机械作业等六堡茶产业社会化服务。
法规适用、工作职责和服务内容
-/
-- 支持开展的服务事项。第一项取「农业社会化服务组织」这类主体或条件，第二项取「鲜叶采摘」这类对应事项。
def listedPair_8100787380ef_13 (scope item : String) : Bool :=
  (["农业社会化服务组织"] : List String).contains scope && (["鲜叶采摘", "茶树修剪", "农业投入品配送"] : List String).contains item
theorem rule_8100787380ef_13 (s i : String) :
    listedPair_8100787380ef_13 s i = true ↔ s ∈ (["农业社会化服务组织"] : List String) ∧ i ∈ (["鲜叶采摘", "茶树修剪", "农业投入品配送"] : List String) := by
  simp only [listedPair_8100787380ef_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8100787380ef_13 "农业社会化服务组织" "鲜叶采摘" = true := by decide
example : listedPair_8100787380ef_13 "农业社会化服务组织" "农业投入品配送" = true := by decide
example : listedPair_8100787380ef_13 "农业社会化服务组织" "未列事项" = false := by decide
example : listedPair_8100787380ef_13 "未列对象" "农业投入品配送" = false := by decide

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第二十一条（节选）　禁止猎捕、收购、销售国家和自治区明令保护的有利于农作物的动物，并保护其栖息、繁殖场所。
法规适用、工作职责和服务内容
-/
-- 仅对国家和自治区明令保护的对象判断禁止行为。第一项取「有利于农作物的动物」这类主体或条件，第二项取「猎捕」这类对应事项。
def listedPair_38c2bb4ab0e1_21 (scope item : String) : Bool :=
  (["有利于农作物的动物"] : List String).contains scope && (["猎捕", "收购", "销售"] : List String).contains item
theorem rule_38c2bb4ab0e1_21 (s i : String) :
    listedPair_38c2bb4ab0e1_21 s i = true ↔ s ∈ (["有利于农作物的动物"] : List String) ∧ i ∈ (["猎捕", "收购", "销售"] : List String) := by
  simp only [listedPair_38c2bb4ab0e1_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_38c2bb4ab0e1_21 "有利于农作物的动物" "猎捕" = true := by decide
example : listedPair_38c2bb4ab0e1_21 "有利于农作物的动物" "销售" = true := by decide
example : listedPair_38c2bb4ab0e1_21 "有利于农作物的动物" "未列事项" = false := by decide
example : listedPair_38c2bb4ab0e1_21 "未列对象" "销售" = false := by decide

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第三条（节选）　集体资产可以按照所有权和经营权分离的原则，采取多种经营方式，实行有偿使用。
法规适用、工作职责和服务内容
-/
-- 集体资产可以采用的原则和使用方式。第一项取「集体资产」这类主体或条件，第二项取「所有权和经营权分离」这类对应事项。
def listedPair_7fdd8cbc6f7a_3 (scope item : String) : Bool :=
  (["集体资产"] : List String).contains scope && (["所有权和经营权分离", "有偿使用"] : List String).contains item
theorem rule_7fdd8cbc6f7a_3 (s i : String) :
    listedPair_7fdd8cbc6f7a_3 s i = true ↔ s ∈ (["集体资产"] : List String) ∧ i ∈ (["所有权和经营权分离", "有偿使用"] : List String) := by
  simp only [listedPair_7fdd8cbc6f7a_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7fdd8cbc6f7a_3 "集体资产" "所有权和经营权分离" = true := by decide
example : listedPair_7fdd8cbc6f7a_3 "集体资产" "有偿使用" = true := by decide
example : listedPair_7fdd8cbc6f7a_3 "集体资产" "未列事项" = false := by decide
example : listedPair_7fdd8cbc6f7a_3 "未列对象" "有偿使用" = false := by decide

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第二十条（节选）　下列事项必须经集体经济组织成员大会或者代表大会讨论通过：1.农村集体经济组织年度财务预算、决算；
法规适用、工作职责和服务内容
-/
-- 两个议事途径任选其一讨论通过，限农村集体经济组织。第一项取「年度财务预算」这类主体或条件，第二项取「成员大会」这类对应事项。
def listedPair_7fdd8cbc6f7a_20 (scope item : String) : Bool :=
  (["年度财务预算", "决算"] : List String).contains scope && (["成员大会", "代表大会"] : List String).contains item
theorem rule_7fdd8cbc6f7a_20 (s i : String) :
    listedPair_7fdd8cbc6f7a_20 s i = true ↔ s ∈ (["年度财务预算", "决算"] : List String) ∧ i ∈ (["成员大会", "代表大会"] : List String) := by
  simp only [listedPair_7fdd8cbc6f7a_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7fdd8cbc6f7a_20 "年度财务预算" "成员大会" = true := by decide
example : listedPair_7fdd8cbc6f7a_20 "决算" "代表大会" = true := by decide
example : listedPair_7fdd8cbc6f7a_20 "年度财务预算" "未列事项" = false := by decide
example : listedPair_7fdd8cbc6f7a_20 "未列对象" "代表大会" = false := by decide

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第十四条（节选）　北海银滩核心保护区的陆域以建设沿海防护林、滨海景观为主，提高植被覆盖率，保持植物多样性，绿化美化环境。
法规适用、工作职责和服务内容
-/
-- 陆域建设的重点。第一项取「北海银滩核心保护区」这类主体或条件，第二项取「沿海防护林」这类对应事项。
def listedPair_a758dd9a3a8e_14 (scope item : String) : Bool :=
  (["北海银滩核心保护区"] : List String).contains scope && (["沿海防护林", "滨海景观"] : List String).contains item
theorem rule_a758dd9a3a8e_14 (s i : String) :
    listedPair_a758dd9a3a8e_14 s i = true ↔ s ∈ (["北海银滩核心保护区"] : List String) ∧ i ∈ (["沿海防护林", "滨海景观"] : List String) := by
  simp only [listedPair_a758dd9a3a8e_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a758dd9a3a8e_14 "北海银滩核心保护区" "沿海防护林" = true := by decide
example : listedPair_a758dd9a3a8e_14 "北海银滩核心保护区" "滨海景观" = true := by decide
example : listedPair_a758dd9a3a8e_14 "北海银滩核心保护区" "未列事项" = false := by decide
example : listedPair_a758dd9a3a8e_14 "未列对象" "滨海景观" = false := by decide

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第五十条（节选）　代表资格审查的主要内容：1.当选代表是否符合宪法、法律规定的代表的基本条件；
法规适用、工作职责和服务内容
-/
-- 首项审查当选代表基本条件的依据。第一项取「代表资格审查」这类主体或条件，第二项取「宪法」这类对应事项。
def listedPair_d618a471594d_50 (scope item : String) : Bool :=
  (["代表资格审查"] : List String).contains scope && (["宪法", "法律"] : List String).contains item
theorem rule_d618a471594d_50 (s i : String) :
    listedPair_d618a471594d_50 s i = true ↔ s ∈ (["代表资格审查"] : List String) ∧ i ∈ (["宪法", "法律"] : List String) := by
  simp only [listedPair_d618a471594d_50, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d618a471594d_50 "代表资格审查" "宪法" = true := by decide
example : listedPair_d618a471594d_50 "代表资格审查" "法律" = true := by decide
example : listedPair_d618a471594d_50 "代表资格审查" "未列事项" = false := by decide
example : listedPair_d618a471594d_50 "未列对象" "法律" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第十二条（节选）　新建人民防空工程应当与城市地下空间开发利用相结合，与地面设施建设相衔接。
法规适用、工作职责和服务内容
-/
-- 首句仅核对相结合和相衔接的规划对象。第一项取「新建人民防空工程」这类主体或条件，第二项取「城市地下空间开发利用」这类对应事项。
def listedPair_46bc5766f329_12 (scope item : String) : Bool :=
  (["新建人民防空工程"] : List String).contains scope && (["城市地下空间开发利用", "地面设施建设"] : List String).contains item
theorem rule_46bc5766f329_12 (s i : String) :
    listedPair_46bc5766f329_12 s i = true ↔ s ∈ (["新建人民防空工程"] : List String) ∧ i ∈ (["城市地下空间开发利用", "地面设施建设"] : List String) := by
  simp only [listedPair_46bc5766f329_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_46bc5766f329_12 "新建人民防空工程" "城市地下空间开发利用" = true := by decide
example : listedPair_46bc5766f329_12 "新建人民防空工程" "地面设施建设" = true := by decide
example : listedPair_46bc5766f329_12 "新建人民防空工程" "未列事项" = false := by decide
example : listedPair_46bc5766f329_12 "未列对象" "地面设施建设" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第十七条（节选）　依法应当结合民用建筑修建的防空地下室，建设单位应当将其与主体工程同步修建，其建设规模和投资规模纳入基本建设计划。
法规适用、工作职责和服务内容
-/
-- 依法结合民用建筑修建防空地下室时纳入计划的两项规模。第一项取「建设单位」这类主体或条件，第二项取「建设规模」这类对应事项。
def listedPair_46bc5766f329_17 (scope item : String) : Bool :=
  (["建设单位"] : List String).contains scope && (["建设规模", "投资规模"] : List String).contains item
theorem rule_46bc5766f329_17 (s i : String) :
    listedPair_46bc5766f329_17 s i = true ↔ s ∈ (["建设单位"] : List String) ∧ i ∈ (["建设规模", "投资规模"] : List String) := by
  simp only [listedPair_46bc5766f329_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_46bc5766f329_17 "建设单位" "建设规模" = true := by decide
example : listedPair_46bc5766f329_17 "建设单位" "投资规模" = true := by decide
example : listedPair_46bc5766f329_17 "建设单位" "未列事项" = false := by decide
example : listedPair_46bc5766f329_17 "未列对象" "投资规模" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第三十七条（节选）　城市人民政府应当组织制定城市人口防空疏散计划。
法规适用、工作职责和服务内容
-/
-- 首句仅判断组织制定机关。第一项取「城市人民政府」这类主体或条件，第二项取「城市人口防空疏散计划」这类对应事项。
def listedPair_46bc5766f329_37 (scope item : String) : Bool :=
  (["城市人民政府"] : List String).contains scope && (["城市人口防空疏散计划"] : List String).contains item
theorem rule_46bc5766f329_37 (s i : String) :
    listedPair_46bc5766f329_37 s i = true ↔ s ∈ (["城市人民政府"] : List String) ∧ i ∈ (["城市人口防空疏散计划"] : List String) := by
  simp only [listedPair_46bc5766f329_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_46bc5766f329_37 "城市人民政府" "城市人口防空疏散计划" = true := by decide
example : listedPair_46bc5766f329_37 "城市人民政府" "城市人口防空疏散计划" = true := by decide
example : listedPair_46bc5766f329_37 "城市人民政府" "未列事项" = false := by decide
example : listedPair_46bc5766f329_37 "未列对象" "城市人口防空疏散计划" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第九条（节选）　公共服务行业用字以规范汉字为基本的服务用字。
法规适用、工作职责和服务内容
-/
-- 基本服务用字。第一项取「公共服务行业」这类主体或条件，第二项取「规范汉字」这类对应事项。
def listedPair_598f5d1b749b_9 (scope item : String) : Bool :=
  (["公共服务行业"] : List String).contains scope && (["规范汉字"] : List String).contains item
theorem rule_598f5d1b749b_9 (s i : String) :
    listedPair_598f5d1b749b_9 s i = true ↔ s ∈ (["公共服务行业"] : List String) ∧ i ∈ (["规范汉字"] : List String) := by
  simp only [listedPair_598f5d1b749b_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_598f5d1b749b_9 "公共服务行业" "规范汉字" = true := by decide
example : listedPair_598f5d1b749b_9 "公共服务行业" "规范汉字" = true := by decide
example : listedPair_598f5d1b749b_9 "公共服务行业" "未列事项" = false := by decide
example : listedPair_598f5d1b749b_9 "未列对象" "规范汉字" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第十二条（节选）　申请举行的集会、游行、示威，有下列情形之一的，不予许可：（一）反对宪法所确定的基本原则的；
法规适用、工作职责和服务内容
-/
-- 适用不予许可的第一项。第一项取「集会」这类主体或条件，第二项取「反对宪法所确定的基本原则」这类对应事项。
def listedPair_3bc7113b5e5a_12 (scope item : String) : Bool :=
  (["集会", "游行", "示威"] : List String).contains scope && (["反对宪法所确定的基本原则"] : List String).contains item
theorem rule_3bc7113b5e5a_12 (s i : String) :
    listedPair_3bc7113b5e5a_12 s i = true ↔ s ∈ (["集会", "游行", "示威"] : List String) ∧ i ∈ (["反对宪法所确定的基本原则"] : List String) := by
  simp only [listedPair_3bc7113b5e5a_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3bc7113b5e5a_12 "集会" "反对宪法所确定的基本原则" = true := by decide
example : listedPair_3bc7113b5e5a_12 "示威" "反对宪法所确定的基本原则" = true := by decide
example : listedPair_3bc7113b5e5a_12 "集会" "未列事项" = false := by decide
example : listedPair_3bc7113b5e5a_12 "未列对象" "反对宪法所确定的基本原则" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第二十三条（节选）　举行集会、游行、示威有下列情形之一的，人民警察应当予以制止：（一）未依法申请或者申请未获许可的；
法规适用、工作职责和服务内容
-/
-- 人民警察应制止的第一项两个分支，指依法须申请的活动。第一项取「集会」这类主体或条件，第二项取「未依法申请」这类对应事项。
def listedPair_3bc7113b5e5a_23 (scope item : String) : Bool :=
  (["集会", "游行", "示威"] : List String).contains scope && (["未依法申请", "申请未获许可"] : List String).contains item
theorem rule_3bc7113b5e5a_23 (s i : String) :
    listedPair_3bc7113b5e5a_23 s i = true ↔ s ∈ (["集会", "游行", "示威"] : List String) ∧ i ∈ (["未依法申请", "申请未获许可"] : List String) := by
  simp only [listedPair_3bc7113b5e5a_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3bc7113b5e5a_23 "集会" "未依法申请" = true := by decide
example : listedPair_3bc7113b5e5a_23 "示威" "申请未获许可" = true := by decide
example : listedPair_3bc7113b5e5a_23 "集会" "未列事项" = false := by decide
example : listedPair_3bc7113b5e5a_23 "未列对象" "申请未获许可" = false := by decide

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第二十九条（节选）　企业单位支付技术贸易费用，按实际发生额计入生产成本。
法规适用、工作职责和服务内容
-/
-- 支付的技术贸易费用按实际发生额计入的科目。第一项取「企业单位」这类主体或条件，第二项取「生产成本」这类对应事项。
def listedPair_c787f8783220_29 (scope item : String) : Bool :=
  (["企业单位"] : List String).contains scope && (["生产成本"] : List String).contains item
theorem rule_c787f8783220_29 (s i : String) :
    listedPair_c787f8783220_29 s i = true ↔ s ∈ (["企业单位"] : List String) ∧ i ∈ (["生产成本"] : List String) := by
  simp only [listedPair_c787f8783220_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c787f8783220_29 "企业单位" "生产成本" = true := by decide
example : listedPair_c787f8783220_29 "企业单位" "生产成本" = true := by decide
example : listedPair_c787f8783220_29 "企业单位" "未列事项" = false := by decide
example : listedPair_c787f8783220_29 "未列对象" "生产成本" = false := by decide

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第五条（节选）　建立自然保护区，要注意保护不同自然地带的典型综合体，以保护热带、亚热带珍稀动植物为重点，为科研、教学提供实验研究基地。
法规适用、工作职责和服务内容
-/
-- 建立时重点保护的珍稀动植物所属气候带。第一项取「自然保护区」这类主体或条件，第二项取「热带」这类对应事项。
def listedPair_ad12079c27ff_5 (scope item : String) : Bool :=
  (["自然保护区"] : List String).contains scope && (["热带", "亚热带"] : List String).contains item
theorem rule_ad12079c27ff_5 (s i : String) :
    listedPair_ad12079c27ff_5 s i = true ↔ s ∈ (["自然保护区"] : List String) ∧ i ∈ (["热带", "亚热带"] : List String) := by
  simp only [listedPair_ad12079c27ff_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ad12079c27ff_5 "自然保护区" "热带" = true := by decide
example : listedPair_ad12079c27ff_5 "自然保护区" "亚热带" = true := by decide
example : listedPair_ad12079c27ff_5 "自然保护区" "未列事项" = false := by decide
example : listedPair_ad12079c27ff_5 "未列对象" "亚热带" = false := by decide

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第二十二条（节选）　本条例具体应用中的问题由广西军区负责解释。
法规适用、工作职责和服务内容
-/
-- 负责解释的机关和范围。第一项取「广西军区」这类主体或条件，第二项取「本条例具体应用中的问题」这类对应事项。
def listedPair_50dd268ac7a5_22 (scope item : String) : Bool :=
  (["广西军区"] : List String).contains scope && (["本条例具体应用中的问题"] : List String).contains item
theorem rule_50dd268ac7a5_22 (s i : String) :
    listedPair_50dd268ac7a5_22 s i = true ↔ s ∈ (["广西军区"] : List String) ∧ i ∈ (["本条例具体应用中的问题"] : List String) := by
  simp only [listedPair_50dd268ac7a5_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_50dd268ac7a5_22 "广西军区" "本条例具体应用中的问题" = true := by decide
example : listedPair_50dd268ac7a5_22 "广西军区" "本条例具体应用中的问题" = true := by decide
example : listedPair_50dd268ac7a5_22 "广西军区" "未列事项" = false := by decide
example : listedPair_50dd268ac7a5_22 "未列对象" "本条例具体应用中的问题" = false := by decide

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第十条（节选）　海洋环境质量评价内容包括海洋化学、海洋生物与生态以及近岸海洋环境状况、主要入海河口和排污口污染物排放等基本情况。
法规适用、工作职责和服务内容
-/
-- 主要内容。第一项取「海洋环境质量评价」这类主体或条件，第二项取「海洋化学」这类对应事项。
def listedPair_14f0bb271a82_10 (scope item : String) : Bool :=
  (["海洋环境质量评价"] : List String).contains scope && (["海洋化学", "海洋生物与生态", "近岸海洋环境状况"] : List String).contains item
theorem rule_14f0bb271a82_10 (s i : String) :
    listedPair_14f0bb271a82_10 s i = true ↔ s ∈ (["海洋环境质量评价"] : List String) ∧ i ∈ (["海洋化学", "海洋生物与生态", "近岸海洋环境状况"] : List String) := by
  simp only [listedPair_14f0bb271a82_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_14f0bb271a82_10 "海洋环境质量评价" "海洋化学" = true := by decide
example : listedPair_14f0bb271a82_10 "海洋环境质量评价" "近岸海洋环境状况" = true := by decide
example : listedPair_14f0bb271a82_10 "海洋环境质量评价" "未列事项" = false := by decide
example : listedPair_14f0bb271a82_10 "未列对象" "近岸海洋环境状况" = false := by decide

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第十九条（节选）　禁止在渔港内进行明火作业或者燃放烟花爆竹。
法规适用、工作职责和服务内容
-/
-- 港内禁止行为。第一项取「渔港」这类主体或条件，第二项取「明火作业」这类对应事项。
def listedPair_ea0fab5e7bb2_19 (scope item : String) : Bool :=
  (["渔港"] : List String).contains scope && (["明火作业", "燃放烟花爆竹"] : List String).contains item
theorem rule_ea0fab5e7bb2_19 (s i : String) :
    listedPair_ea0fab5e7bb2_19 s i = true ↔ s ∈ (["渔港"] : List String) ∧ i ∈ (["明火作业", "燃放烟花爆竹"] : List String) := by
  simp only [listedPair_ea0fab5e7bb2_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ea0fab5e7bb2_19 "渔港" "明火作业" = true := by decide
example : listedPair_ea0fab5e7bb2_19 "渔港" "燃放烟花爆竹" = true := by decide
example : listedPair_ea0fab5e7bb2_19 "渔港" "未列事项" = false := by decide
example : listedPair_ea0fab5e7bb2_19 "未列对象" "燃放烟花爆竹" = false := by decide

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第八条（节选）　烟草制品生产企业必须在其生产的卷烟、雪茄烟包装上标明焦油含量等级和"吸烟有害健康"中文字样。
法规适用、工作职责和服务内容
-/
-- 生产企业须在包装上标注等级及相应中文警语。第一项取「卷烟」这类主体或条件，第二项取「焦油含量等级」这类对应事项。
def listedPair_4d61dcf6cbba_8 (scope item : String) : Bool :=
  (["卷烟", "雪茄烟"] : List String).contains scope && (["焦油含量等级", "吸烟有害健康"] : List String).contains item
theorem rule_4d61dcf6cbba_8 (s i : String) :
    listedPair_4d61dcf6cbba_8 s i = true ↔ s ∈ (["卷烟", "雪茄烟"] : List String) ∧ i ∈ (["焦油含量等级", "吸烟有害健康"] : List String) := by
  simp only [listedPair_4d61dcf6cbba_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4d61dcf6cbba_8 "卷烟" "焦油含量等级" = true := by decide
example : listedPair_4d61dcf6cbba_8 "雪茄烟" "吸烟有害健康" = true := by decide
example : listedPair_4d61dcf6cbba_8 "卷烟" "未列事项" = false := by decide
example : listedPair_4d61dcf6cbba_8 "未列对象" "吸烟有害健康" = false := by decide

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第十三条（节选）　特种行业经营者法定代表人或者负责人为治安责任人，负责治安防范工作。
法规适用、工作职责和服务内容
-/
-- 特种行业经营者所列身份对应的责任，不涉及共同责任人分支。第一项取「法定代表人」这类主体或条件，第二项取「治安责任人」这类对应事项。
def listedPair_a57812cb04a6_13 (scope item : String) : Bool :=
  (["法定代表人", "负责人"] : List String).contains scope && (["治安责任人"] : List String).contains item
theorem rule_a57812cb04a6_13 (s i : String) :
    listedPair_a57812cb04a6_13 s i = true ↔ s ∈ (["法定代表人", "负责人"] : List String) ∧ i ∈ (["治安责任人"] : List String) := by
  simp only [listedPair_a57812cb04a6_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a57812cb04a6_13 "法定代表人" "治安责任人" = true := by decide
example : listedPair_a57812cb04a6_13 "负责人" "治安责任人" = true := by decide
example : listedPair_a57812cb04a6_13 "法定代表人" "未列事项" = false := by decide
example : listedPair_a57812cb04a6_13 "未列对象" "治安责任人" = false := by decide

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第十三条（节选）　新安装的乘客电梯，制造单位应当配备具有运行参数采集和网络远程传输功能的监测装置**，**并提供标准数据接口。
法规适用、工作职责和服务内容
-/
-- 本条设备配备义务的产品范围和承担主体。第一项取「新安装的乘客电梯」这类主体或条件，第二项取「制造单位」这类对应事项。
def listedPair_aa9480b84d91_13 (scope item : String) : Bool :=
  (["新安装的乘客电梯"] : List String).contains scope && (["制造单位"] : List String).contains item
theorem rule_aa9480b84d91_13 (s i : String) :
    listedPair_aa9480b84d91_13 s i = true ↔ s ∈ (["新安装的乘客电梯"] : List String) ∧ i ∈ (["制造单位"] : List String) := by
  simp only [listedPair_aa9480b84d91_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_aa9480b84d91_13 "新安装的乘客电梯" "制造单位" = true := by decide
example : listedPair_aa9480b84d91_13 "新安装的乘客电梯" "制造单位" = true := by decide
example : listedPair_aa9480b84d91_13 "新安装的乘客电梯" "未列事项" = false := by decide
example : listedPair_aa9480b84d91_13 "未列对象" "制造单位" = false := by decide

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第三十八条（节选）　自治区拓宽知识产权对外交流合作渠道，推动与共建“一带一路”国家、地区和相关国际组织的交流合作，建设面向东盟国家、区域全面经济伙伴关系协定成员国等的国际知识产权开放合作平台，提升知识产权对外开放合作水平。
法规适用、工作职责和服务内容
-/
-- 共建一带一路交流合作对象范围。第一项取「知识产权」这类主体或条件，第二项取「国家」这类对应事项。
def listedPair_ce6ed26cd901_38 (scope item : String) : Bool :=
  (["知识产权"] : List String).contains scope && (["国家", "地区", "相关国际组织"] : List String).contains item
theorem rule_ce6ed26cd901_38 (s i : String) :
    listedPair_ce6ed26cd901_38 s i = true ↔ s ∈ (["知识产权"] : List String) ∧ i ∈ (["国家", "地区", "相关国际组织"] : List String) := by
  simp only [listedPair_ce6ed26cd901_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ce6ed26cd901_38 "知识产权" "国家" = true := by decide
example : listedPair_ce6ed26cd901_38 "知识产权" "相关国际组织" = true := by decide
example : listedPair_ce6ed26cd901_38 "知识产权" "未列事项" = false := by decide
example : listedPair_ce6ed26cd901_38 "未列对象" "相关国际组织" = false := by decide

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第三条（节选）　自治区、设区的市、县（市、区）科协由所属自然科学、技术科学、工程技术及其相关学科的学会（协会）和下一级科协组成。
法规适用、工作职责和服务内容
-/
-- 组成学会所属的部分学科。第一项取「科协」这类主体或条件，第二项取「自然科学」这类对应事项。
def listedPair_bcadcf823a91_3 (scope item : String) : Bool :=
  (["科协"] : List String).contains scope && (["自然科学", "技术科学", "工程技术"] : List String).contains item
theorem rule_bcadcf823a91_3 (s i : String) :
    listedPair_bcadcf823a91_3 s i = true ↔ s ∈ (["科协"] : List String) ∧ i ∈ (["自然科学", "技术科学", "工程技术"] : List String) := by
  simp only [listedPair_bcadcf823a91_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bcadcf823a91_3 "科协" "自然科学" = true := by decide
example : listedPair_bcadcf823a91_3 "科协" "工程技术" = true := by decide
example : listedPair_bcadcf823a91_3 "科协" "未列事项" = false := by decide
example : listedPair_bcadcf823a91_3 "未列对象" "工程技术" = false := by decide

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第十八条（节选）　计划免疫对象不按规定进行预防接种的，应当责令限期接种。
法规适用、工作职责和服务内容
-/
-- 仅列计划免疫对象违规后的行政处理。第一项取「不按规定进行预防接种」这类主体或条件，第二项取「责令限期接种」这类对应事项。
def listedPair_bb4dc76cee02_18 (scope item : String) : Bool :=
  (["不按规定进行预防接种"] : List String).contains scope && (["责令限期接种"] : List String).contains item
theorem rule_bb4dc76cee02_18 (s i : String) :
    listedPair_bb4dc76cee02_18 s i = true ↔ s ∈ (["不按规定进行预防接种"] : List String) ∧ i ∈ (["责令限期接种"] : List String) := by
  simp only [listedPair_bb4dc76cee02_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bb4dc76cee02_18 "不按规定进行预防接种" "责令限期接种" = true := by decide
example : listedPair_bb4dc76cee02_18 "不按规定进行预防接种" "责令限期接种" = true := by decide
example : listedPair_bb4dc76cee02_18 "不按规定进行预防接种" "未列事项" = false := by decide
example : listedPair_bb4dc76cee02_18 "未列对象" "责令限期接种" = false := by decide

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第三条（节选）　农业合作试验区以建立良种引进繁育，农产品生产、加工、销售，农业科学研究、农业科技信息服务体系和标准化示范基地为目标，建设成为海峡两岸农业技术交流与产业、项目合作的平台。
法规适用、工作职责和服务内容
-/
-- 农产品相关领域。第一项取「农业合作试验区」这类主体或条件，第二项取「生产」这类对应事项。
def listedPair_f121466f2ac8_3 (scope item : String) : Bool :=
  (["农业合作试验区"] : List String).contains scope && (["生产", "加工", "销售"] : List String).contains item
theorem rule_f121466f2ac8_3 (s i : String) :
    listedPair_f121466f2ac8_3 s i = true ↔ s ∈ (["农业合作试验区"] : List String) ∧ i ∈ (["生产", "加工", "销售"] : List String) := by
  simp only [listedPair_f121466f2ac8_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f121466f2ac8_3 "农业合作试验区" "生产" = true := by decide
example : listedPair_f121466f2ac8_3 "农业合作试验区" "销售" = true := by decide
example : listedPair_f121466f2ac8_3 "农业合作试验区" "未列事项" = false := by decide
example : listedPair_f121466f2ac8_3 "未列对象" "销售" = false := by decide

end LocalLaw.Supplement
