import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第四十七条（节选）　依托自贸试验区发展长江航运业务，培育航运保险、海事仲裁、船舶检测认证、船舶经纪等高端航运服务业态。
地方服务对象、资金分配和明列政策事项
-/
-- 核对依托自贸试验区培育的航运服务业态。第一项取「长江航运业务」这类主体或条件，第二项取「航运保险」这类对应事项。
def listedPair_42a3bf1a96dd_47 (scope item : String) : Bool :=
  (["长江航运业务"] : List String).contains scope && (["航运保险", "海事仲裁", "船舶检测认证", "船舶经纪"] : List String).contains item
theorem rule_42a3bf1a96dd_47 (s i : String) :
    listedPair_42a3bf1a96dd_47 s i = true ↔ s ∈ (["长江航运业务"] : List String) ∧ i ∈ (["航运保险", "海事仲裁", "船舶检测认证", "船舶经纪"] : List String) := by
  simp only [listedPair_42a3bf1a96dd_47, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_42a3bf1a96dd_47 "长江航运业务" "航运保险" = true := by decide
example : listedPair_42a3bf1a96dd_47 "长江航运业务" "船舶经纪" = true := by decide
example : listedPair_42a3bf1a96dd_47 "长江航运业务" "未列事项" = false := by decide
example : listedPair_42a3bf1a96dd_47 "未列对象" "船舶经纪" = false := by decide

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第十七条（节选）　捐献人的捐献意愿、捐献行为和人格尊严受社会尊重和法律保护。
地方服务对象、资金分配和明列政策事项
-/
-- 核对应受尊重和法律保护的事项。第一项取「捐献人」这类主体或条件，第二项取「捐献意愿」这类对应事项。
def listedPair_f66958f37e39_17 (scope item : String) : Bool :=
  (["捐献人"] : List String).contains scope && (["捐献意愿", "捐献行为", "人格尊严"] : List String).contains item
theorem rule_f66958f37e39_17 (s i : String) :
    listedPair_f66958f37e39_17 s i = true ↔ s ∈ (["捐献人"] : List String) ∧ i ∈ (["捐献意愿", "捐献行为", "人格尊严"] : List String) := by
  simp only [listedPair_f66958f37e39_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f66958f37e39_17 "捐献人" "捐献意愿" = true := by decide
example : listedPair_f66958f37e39_17 "捐献人" "人格尊严" = true := by decide
example : listedPair_f66958f37e39_17 "捐献人" "未列事项" = false := by decide
example : listedPair_f66958f37e39_17 "未列对象" "人格尊严" = false := by decide

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第十条（节选）　代表团团长召集并主持本团全体会议，组织本团审议会议议案和有关报告，反映本团对议案和有关报告的审议意见，主持在本团会议上的询问、质询，传达、贯彻主席团会议的决定和有关事项，处理本团的其他工作事项。
地方服务对象、资金分配和明列政策事项
-/
-- 限本团全体会议的召集和主持职责。第一项取「代表团团长」这类主体或条件，第二项取「召集」这类对应事项。
def listedPair_84590a6880d3_10 (scope item : String) : Bool :=
  (["代表团团长"] : List String).contains scope && (["召集", "主持"] : List String).contains item
theorem rule_84590a6880d3_10 (s i : String) :
    listedPair_84590a6880d3_10 s i = true ↔ s ∈ (["代表团团长"] : List String) ∧ i ∈ (["召集", "主持"] : List String) := by
  simp only [listedPair_84590a6880d3_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_84590a6880d3_10 "代表团团长" "召集" = true := by decide
example : listedPair_84590a6880d3_10 "代表团团长" "主持" = true := by decide
example : listedPair_84590a6880d3_10 "代表团团长" "未列事项" = false := by decide
example : listedPair_84590a6880d3_10 "未列对象" "主持" = false := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第四条（节选）　农村土地承包经营应当明晰所有权、稳定承包权、放活经营权，依照公平、公正、公开及有利于规模经营、发挥土地效益原则，稳步推进土地承包经营体制创新，促进工业化、城镇化和农业现代化。
地方服务对象、资金分配和明列政策事项
-/
-- 核对明列原则。第一项取「农村土地承包经营」这类主体或条件，第二项取「公平」这类对应事项。
def listedPair_5f82e110aae9_4 (scope item : String) : Bool :=
  (["农村土地承包经营"] : List String).contains scope && (["公平", "公正", "公开"] : List String).contains item
theorem rule_5f82e110aae9_4 (s i : String) :
    listedPair_5f82e110aae9_4 s i = true ↔ s ∈ (["农村土地承包经营"] : List String) ∧ i ∈ (["公平", "公正", "公开"] : List String) := by
  simp only [listedPair_5f82e110aae9_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5f82e110aae9_4 "农村土地承包经营" "公平" = true := by decide
example : listedPair_5f82e110aae9_4 "农村土地承包经营" "公开" = true := by decide
example : listedPair_5f82e110aae9_4 "农村土地承包经营" "未列事项" = false := by decide
example : listedPair_5f82e110aae9_4 "未列对象" "公开" = false := by decide

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第三十九条（节选）　财政扶贫资金主要依据贫困地区自然条件、基础设施状况、贫困村和贫困人口数量、地方财政收入、农民人均收入、资金使用效益等因素进行分配。
地方服务对象、资金分配和明列政策事项
-/
-- 核对主要分配依据，不确定各因素权重。第一项取「财政扶贫资金」这类主体或条件，第二项取「贫困地区自然条件」这类对应事项。
def listedPair_26c40f5c1c83_39 (scope item : String) : Bool :=
  (["财政扶贫资金"] : List String).contains scope && (["贫困地区自然条件", "基础设施状况", "贫困村和贫困人口数量", "地方财政收入", "农民人均收入", "资金使用效益"] : List String).contains item
theorem rule_26c40f5c1c83_39 (s i : String) :
    listedPair_26c40f5c1c83_39 s i = true ↔ s ∈ (["财政扶贫资金"] : List String) ∧ i ∈ (["贫困地区自然条件", "基础设施状况", "贫困村和贫困人口数量", "地方财政收入", "农民人均收入", "资金使用效益"] : List String) := by
  simp only [listedPair_26c40f5c1c83_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_26c40f5c1c83_39 "财政扶贫资金" "贫困地区自然条件" = true := by decide
example : listedPair_26c40f5c1c83_39 "财政扶贫资金" "资金使用效益" = true := by decide
example : listedPair_26c40f5c1c83_39 "财政扶贫资金" "未列事项" = false := by decide
example : listedPair_26c40f5c1c83_39 "未列对象" "资金使用效益" = false := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第十八条（节选）　编制城乡规划应当包含"绿线、紫线、蓝线、黄线"等规划，并建立相应管理制度。
地方服务对象、资金分配和明列政策事项
-/
-- 核对应包含的规划类别。第一项取「城乡规划」这类主体或条件，第二项取「绿线」这类对应事项。
def listedPair_8182a9dcd187_18 (scope item : String) : Bool :=
  (["城乡规划"] : List String).contains scope && (["绿线", "紫线", "蓝线", "黄线"] : List String).contains item
theorem rule_8182a9dcd187_18 (s i : String) :
    listedPair_8182a9dcd187_18 s i = true ↔ s ∈ (["城乡规划"] : List String) ∧ i ∈ (["绿线", "紫线", "蓝线", "黄线"] : List String) := by
  simp only [listedPair_8182a9dcd187_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8182a9dcd187_18 "城乡规划" "绿线" = true := by decide
example : listedPair_8182a9dcd187_18 "城乡规划" "黄线" = true := by decide
example : listedPair_8182a9dcd187_18 "城乡规划" "未列事项" = false := by decide
example : listedPair_8182a9dcd187_18 "未列对象" "黄线" = false := by decide

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第十九条（节选）　少数民族语言文字的使用依据宪法、民族区域自治法及其他法律的有关规定。
地方服务对象、资金分配和明列政策事项
-/
-- 核对使用所依据的法律，其他法律未排除。第一项取「少数民族语言文字」这类主体或条件，第二项取「宪法」这类对应事项。
def listedPair_bedfb3cb109e_19 (scope item : String) : Bool :=
  (["少数民族语言文字"] : List String).contains scope && (["宪法", "民族区域自治法"] : List String).contains item
theorem rule_bedfb3cb109e_19 (s i : String) :
    listedPair_bedfb3cb109e_19 s i = true ↔ s ∈ (["少数民族语言文字"] : List String) ∧ i ∈ (["宪法", "民族区域自治法"] : List String) := by
  simp only [listedPair_bedfb3cb109e_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bedfb3cb109e_19 "少数民族语言文字" "宪法" = true := by decide
example : listedPair_bedfb3cb109e_19 "少数民族语言文字" "民族区域自治法" = true := by decide
example : listedPair_bedfb3cb109e_19 "少数民族语言文字" "未列事项" = false := by decide
example : listedPair_bedfb3cb109e_19 "未列对象" "民族区域自治法" = false := by decide

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第六条（节选）　房地产开发用地，可依法通过土地使用权出让或划拨取得。
地方服务对象、资金分配和明列政策事项
-/
-- 核对依法取得土地使用权的方式。第一项取「房地产开发用地」这类主体或条件，第二项取「出让」这类对应事项。
def listedPair_fda55aeaff0f_6 (scope item : String) : Bool :=
  (["房地产开发用地"] : List String).contains scope && (["出让", "划拨"] : List String).contains item
theorem rule_fda55aeaff0f_6 (s i : String) :
    listedPair_fda55aeaff0f_6 s i = true ↔ s ∈ (["房地产开发用地"] : List String) ∧ i ∈ (["出让", "划拨"] : List String) := by
  simp only [listedPair_fda55aeaff0f_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fda55aeaff0f_6 "房地产开发用地" "出让" = true := by decide
example : listedPair_fda55aeaff0f_6 "房地产开发用地" "划拨" = true := by decide
example : listedPair_fda55aeaff0f_6 "房地产开发用地" "未列事项" = false := by decide
example : listedPair_fda55aeaff0f_6 "未列对象" "划拨" = false := by decide

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第四十四条（节选）　妇女对夫妻共同财产享有与其配偶平等的占有、使用、收益和处分的权利，不受双方收入状况等情形的影响。
地方服务对象、资金分配和明列政策事项
-/
-- 核对妇女与配偶享有平等权利的权能，收入不作为条件。第一项取「夫妻共同财产」这类主体或条件，第二项取「占有」这类对应事项。
def listedPair_404c86af48be_44 (scope item : String) : Bool :=
  (["夫妻共同财产"] : List String).contains scope && (["占有", "使用", "收益", "处分"] : List String).contains item
theorem rule_404c86af48be_44 (s i : String) :
    listedPair_404c86af48be_44 s i = true ↔ s ∈ (["夫妻共同财产"] : List String) ∧ i ∈ (["占有", "使用", "收益", "处分"] : List String) := by
  simp only [listedPair_404c86af48be_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_404c86af48be_44 "夫妻共同财产" "占有" = true := by decide
example : listedPair_404c86af48be_44 "夫妻共同财产" "处分" = true := by decide
example : listedPair_404c86af48be_44 "夫妻共同财产" "未列事项" = false := by decide
example : listedPair_404c86af48be_44 "未列对象" "处分" = false := by decide

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第三十九条（节选）　宾馆饭店适用一般工业企业相同的用水、用电、用气价格标准。
地方服务对象、资金分配和明列政策事项
-/
-- 与一般工业企业价格标准一致的明列事项。第一项取「宾馆饭店」这类主体或条件，第二项取「用水」这类对应事项。
def listedPair_f1ee77ccddae_39 (scope item : String) : Bool :=
  (["宾馆饭店"] : List String).contains scope && (["用水", "用电", "用气"] : List String).contains item
theorem rule_f1ee77ccddae_39 (s i : String) :
    listedPair_f1ee77ccddae_39 s i = true ↔ s ∈ (["宾馆饭店"] : List String) ∧ i ∈ (["用水", "用电", "用气"] : List String) := by
  simp only [listedPair_f1ee77ccddae_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f1ee77ccddae_39 "宾馆饭店" "用水" = true := by decide
example : listedPair_f1ee77ccddae_39 "宾馆饭店" "用气" = true := by decide
example : listedPair_f1ee77ccddae_39 "宾馆饭店" "未列事项" = false := by decide
example : listedPair_f1ee77ccddae_39 "未列对象" "用气" = false := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第七条（节选）　消费者依法享有人身财产安全权、知情权、自主选择权、公平交易权、获得赔偿权、获得消费和相关知识权、受尊重权、个人信息受保护权、监督权，以及依法成立维护自身合法权益的社会组织的权利。
地方服务对象、资金分配和明列政策事项
-/
-- 仅核对消费者依法享有的部分权利。第一项取「消费者」这类主体或条件，第二项取「知情权」这类对应事项。
def listedPair_95bd2cc527c3_7 (scope item : String) : Bool :=
  (["消费者"] : List String).contains scope && (["知情权", "自主选择权", "公平交易权", "获得赔偿权", "个人信息受保护权", "监督权"] : List String).contains item
theorem rule_95bd2cc527c3_7 (s i : String) :
    listedPair_95bd2cc527c3_7 s i = true ↔ s ∈ (["消费者"] : List String) ∧ i ∈ (["知情权", "自主选择权", "公平交易权", "获得赔偿权", "个人信息受保护权", "监督权"] : List String) := by
  simp only [listedPair_95bd2cc527c3_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_95bd2cc527c3_7 "消费者" "知情权" = true := by decide
example : listedPair_95bd2cc527c3_7 "消费者" "监督权" = true := by decide
example : listedPair_95bd2cc527c3_7 "消费者" "未列事项" = false := by decide
example : listedPair_95bd2cc527c3_7 "未列对象" "监督权" = false := by decide

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第十四条（节选）　科协引导和支持科技工作者深入农村，通过开展技术咨询、技术诊断、科技培训以及指导农村专业技术协会等，普及推广农业科技知识、先进技术和优良品种，推动建立现代农业科普示范基地，发挥科技示范带动作用，促进农业和农村经济发展。
地方服务对象、资金分配和明列政策事项
-/
-- 科协引导支持深入农村的活动类型。第一项取「科技工作者」这类主体或条件，第二项取「技术咨询」这类对应事项。
def listedPair_bdaaecb9f166_14 (scope item : String) : Bool :=
  (["科技工作者"] : List String).contains scope && (["技术咨询", "技术诊断", "科技培训"] : List String).contains item
theorem rule_bdaaecb9f166_14 (s i : String) :
    listedPair_bdaaecb9f166_14 s i = true ↔ s ∈ (["科技工作者"] : List String) ∧ i ∈ (["技术咨询", "技术诊断", "科技培训"] : List String) := by
  simp only [listedPair_bdaaecb9f166_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bdaaecb9f166_14 "科技工作者" "技术咨询" = true := by decide
example : listedPair_bdaaecb9f166_14 "科技工作者" "科技培训" = true := by decide
example : listedPair_bdaaecb9f166_14 "科技工作者" "未列事项" = false := by decide
example : listedPair_bdaaecb9f166_14 "未列对象" "科技培训" = false := by decide

end LocalLaw.Supplement
