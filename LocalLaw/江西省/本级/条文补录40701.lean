import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第二条（节选）　三清山风景名胜区的范围，按照国务院批准的《三清山风景名胜区总体规划》（以下简称《总体规划》）确定的界线坐标划定。
公共服务的适用对象、机构任务与政策范围
-/
-- 以国务院批准规划确定的界线坐标为准。第一项取「三清山风景名胜区」这类主体或条件，第二项取「三清山风景名胜区总体规划」这类对应事项。
def listedPair_ecad950d4b36_2 (scope item : String) : Bool :=
  (["三清山风景名胜区"] : List String).contains scope && (["三清山风景名胜区总体规划"] : List String).contains item
theorem rule_ecad950d4b36_2 (s i : String) :
    listedPair_ecad950d4b36_2 s i = true ↔ s ∈ (["三清山风景名胜区"] : List String) ∧ i ∈ (["三清山风景名胜区总体规划"] : List String) := by
  simp only [listedPair_ecad950d4b36_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ecad950d4b36_2 "三清山风景名胜区" "三清山风景名胜区总体规划" = true := by decide
example : listedPair_ecad950d4b36_2 "三清山风景名胜区" "三清山风景名胜区总体规划" = true := by decide
example : listedPair_ecad950d4b36_2 "三清山风景名胜区" "未列事项" = false := by decide
example : listedPair_ecad950d4b36_2 "未列对象" "三清山风景名胜区总体规划" = false := by decide

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第五十六条（节选）　本条例所称历史环境要素，是指反映村落历史风貌、构成村落特征的要素，如塔桥亭阁、井泉沟渠、壕沟寨墙、堤坝涵洞、石阶铺地、码头驳岸、碑幢刻石、庭院园林、古树名木以及传统产业遗存、历史上建造的用于生产、生活、消防、防盗、防御的设施等。
公共服务的适用对象、机构任务与政策范围
-/
-- 以反映村落历史风貌并构成其特征为前提的例示。第一项取「历史环境要素」这类主体或条件，第二项取「塔桥亭阁」这类对应事项。
def listedPair_ec49ceb88006_56 (scope item : String) : Bool :=
  (["历史环境要素"] : List String).contains scope && (["塔桥亭阁", "井泉沟渠", "壕沟寨墙", "堤坝涵洞", "石阶铺地"] : List String).contains item
theorem rule_ec49ceb88006_56 (s i : String) :
    listedPair_ec49ceb88006_56 s i = true ↔ s ∈ (["历史环境要素"] : List String) ∧ i ∈ (["塔桥亭阁", "井泉沟渠", "壕沟寨墙", "堤坝涵洞", "石阶铺地"] : List String) := by
  simp only [listedPair_ec49ceb88006_56, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ec49ceb88006_56 "历史环境要素" "塔桥亭阁" = true := by decide
example : listedPair_ec49ceb88006_56 "历史环境要素" "石阶铺地" = true := by decide
example : listedPair_ec49ceb88006_56 "历史环境要素" "未列事项" = false := by decide
example : listedPair_ec49ceb88006_56 "未列对象" "石阶铺地" = false := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第三十四条（节选）　鼓励农作物种子生产经营者依法自愿成立种子行业协会，加强行业自律管理，维护成员合法权益，为成员和行业发展提供品种试验、展示示范、信息交流、技术培训、信用建设、市场营销、品牌培育和咨询等服务。
公共服务的适用对象、机构任务与政策范围
-/
-- 鼓励依法自愿成立的行业组织。第一项取「农作物种子生产经营者」这类主体或条件，第二项取「种子行业协会」这类对应事项。
def listedPair_71ae564d8fc3_34 (scope item : String) : Bool :=
  (["农作物种子生产经营者"] : List String).contains scope && (["种子行业协会"] : List String).contains item
theorem rule_71ae564d8fc3_34 (s i : String) :
    listedPair_71ae564d8fc3_34 s i = true ↔ s ∈ (["农作物种子生产经营者"] : List String) ∧ i ∈ (["种子行业协会"] : List String) := by
  simp only [listedPair_71ae564d8fc3_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_71ae564d8fc3_34 "农作物种子生产经营者" "种子行业协会" = true := by decide
example : listedPair_71ae564d8fc3_34 "农作物种子生产经营者" "种子行业协会" = true := by decide
example : listedPair_71ae564d8fc3_34 "农作物种子生产经营者" "未列事项" = false := by decide
example : listedPair_71ae564d8fc3_34 "未列对象" "种子行业协会" = false := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第五十条（节选）　本条例下列用语的含义是：（一）农作物种子是指粮食、棉花、油料（木本油料除外）、麻类、糖料、蔬菜、果树（干果类除外）、茶、花卉（木本花卉除外）、桑树、烟草、中药材（木本药材除外）、草类（观赏草类除外）、绿肥、食用菌等农作物的籽粒、果实、根、茎、苗、芽、叶、花、孢子等种植材料或者繁殖材料。
公共服务的适用对象、机构任务与政策范围
-/
-- 仅列举定义中的部分作物，未含带例外项。第一项取「农作物种子」这类主体或条件，第二项取「粮食」这类对应事项。
def listedPair_71ae564d8fc3_50 (scope item : String) : Bool :=
  (["农作物种子"] : List String).contains scope && (["粮食", "棉花", "麻类", "糖料", "蔬菜"] : List String).contains item
theorem rule_71ae564d8fc3_50 (s i : String) :
    listedPair_71ae564d8fc3_50 s i = true ↔ s ∈ (["农作物种子"] : List String) ∧ i ∈ (["粮食", "棉花", "麻类", "糖料", "蔬菜"] : List String) := by
  simp only [listedPair_71ae564d8fc3_50, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_71ae564d8fc3_50 "农作物种子" "粮食" = true := by decide
example : listedPair_71ae564d8fc3_50 "农作物种子" "蔬菜" = true := by decide
example : listedPair_71ae564d8fc3_50 "农作物种子" "未列事项" = false := by decide
example : listedPair_71ae564d8fc3_50 "未列对象" "蔬菜" = false := by decide

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第二十六条（节选）　省、设区的市的人民代表大会代表候选人，按选举单位提名产生。
公共服务的适用对象、机构任务与政策范围
-/
-- 相应层级人大代表候选人提名方式。第一项取「省」这类主体或条件，第二项取「按选举单位提名产生」这类对应事项。
def listedPair_a29e12877af3_26 (scope item : String) : Bool :=
  (["省", "设区的市"] : List String).contains scope && (["按选举单位提名产生"] : List String).contains item
theorem rule_a29e12877af3_26 (s i : String) :
    listedPair_a29e12877af3_26 s i = true ↔ s ∈ (["省", "设区的市"] : List String) ∧ i ∈ (["按选举单位提名产生"] : List String) := by
  simp only [listedPair_a29e12877af3_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a29e12877af3_26 "省" "按选举单位提名产生" = true := by decide
example : listedPair_a29e12877af3_26 "设区的市" "按选举单位提名产生" = true := by decide
example : listedPair_a29e12877af3_26 "省" "未列事项" = false := by decide
example : listedPair_a29e12877af3_26 "未列对象" "按选举单位提名产生" = false := by decide

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第三十条（节选）　代表候选人名单、正式代表候选人名单和选票上的代表候选人，以姓氏笔画为序排列。
公共服务的适用对象、机构任务与政策范围
-/
-- 候选人排序的适用载体和依据。第一项取「代表候选人名单」这类主体或条件，第二项取「姓氏笔画」这类对应事项。
def listedPair_a29e12877af3_30 (scope item : String) : Bool :=
  (["代表候选人名单", "正式代表候选人名单", "选票"] : List String).contains scope && (["姓氏笔画"] : List String).contains item
theorem rule_a29e12877af3_30 (s i : String) :
    listedPair_a29e12877af3_30 s i = true ↔ s ∈ (["代表候选人名单", "正式代表候选人名单", "选票"] : List String) ∧ i ∈ (["姓氏笔画"] : List String) := by
  simp only [listedPair_a29e12877af3_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a29e12877af3_30 "代表候选人名单" "姓氏笔画" = true := by decide
example : listedPair_a29e12877af3_30 "选票" "姓氏笔画" = true := by decide
example : listedPair_a29e12877af3_30 "代表候选人名单" "未列事项" = false := by decide
example : listedPair_a29e12877af3_30 "未列对象" "姓氏笔画" = false := by decide

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第七条（节选）　经婚前医学检查，对诊断患医学上认为不宜生育的严重遗传性疾病的，医师应当向男女双方说明情况，提出医学意见。
公共服务的适用对象、机构任务与政策范围
-/
-- 限原文所列婚检诊断成立，面向男女双方的说明义务。第一项取「医师」这类主体或条件，第二项取「说明情况」这类对应事项。
def listedPair_930992925cd6_7 (scope item : String) : Bool :=
  (["医师"] : List String).contains scope && (["说明情况", "提出医学意见"] : List String).contains item
theorem rule_930992925cd6_7 (s i : String) :
    listedPair_930992925cd6_7 s i = true ↔ s ∈ (["医师"] : List String) ∧ i ∈ (["说明情况", "提出医学意见"] : List String) := by
  simp only [listedPair_930992925cd6_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_930992925cd6_7 "医师" "说明情况" = true := by decide
example : listedPair_930992925cd6_7 "医师" "提出医学意见" = true := by decide
example : listedPair_930992925cd6_7 "医师" "未列事项" = false := by decide
example : listedPair_930992925cd6_7 "未列对象" "提出医学意见" = false := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第四十二条（节选）　本办法所称猎捕，包括捕捉、捕捞、捕杀。
公共服务的适用对象、机构任务与政策范围
-/
-- 本办法列举的行为范围。第一项取「猎捕」这类主体或条件，第二项取「捕捉」这类对应事项。
def listedPair_ef334dbfde52_42 (scope item : String) : Bool :=
  (["猎捕"] : List String).contains scope && (["捕捉", "捕捞", "捕杀"] : List String).contains item
theorem rule_ef334dbfde52_42 (s i : String) :
    listedPair_ef334dbfde52_42 s i = true ↔ s ∈ (["猎捕"] : List String) ∧ i ∈ (["捕捉", "捕捞", "捕杀"] : List String) := by
  simp only [listedPair_ef334dbfde52_42, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ef334dbfde52_42 "猎捕" "捕捉" = true := by decide
example : listedPair_ef334dbfde52_42 "猎捕" "捕杀" = true := by decide
example : listedPair_ef334dbfde52_42 "猎捕" "未列事项" = false := by decide
example : listedPair_ef334dbfde52_42 "未列对象" "捕杀" = false := by decide

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第二十条（节选）　土地改革以前有关山林权属的证据，不能作为现在确定山林权属的依据。
公共服务的适用对象、机构任务与政策范围
-/
-- 该阶段相关证据不得作为现在确权依据。第一项取「土地改革以前」这类主体或条件，第二项取「山林权属的证据」这类对应事项。
def listedPair_a044e6e804ab_20 (scope item : String) : Bool :=
  (["土地改革以前"] : List String).contains scope && (["山林权属的证据"] : List String).contains item
theorem rule_a044e6e804ab_20 (s i : String) :
    listedPair_a044e6e804ab_20 s i = true ↔ s ∈ (["土地改革以前"] : List String) ∧ i ∈ (["山林权属的证据"] : List String) := by
  simp only [listedPair_a044e6e804ab_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a044e6e804ab_20 "土地改革以前" "山林权属的证据" = true := by decide
example : listedPair_a044e6e804ab_20 "土地改革以前" "山林权属的证据" = true := by decide
example : listedPair_a044e6e804ab_20 "土地改革以前" "未列事项" = false := by decide
example : listedPair_a044e6e804ab_20 "未列对象" "山林权属的证据" = false := by decide

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第二十条（节选）　各级广播电视监测台（站）负责监测广播电视的技术质量，检查广播电视频率规划的实施和使用情况。
公共服务的适用对象、机构任务与政策范围
-/
-- 前者应予监测，后者应检查实施与使用情况。第一项取「广播电视监测台（站）」这类主体或条件，第二项取「技术质量」这类对应事项。
def listedPair_3c7c0a43d31e_20 (scope item : String) : Bool :=
  (["广播电视监测台（站）"] : List String).contains scope && (["技术质量", "频率规划"] : List String).contains item
theorem rule_3c7c0a43d31e_20 (s i : String) :
    listedPair_3c7c0a43d31e_20 s i = true ↔ s ∈ (["广播电视监测台（站）"] : List String) ∧ i ∈ (["技术质量", "频率规划"] : List String) := by
  simp only [listedPair_3c7c0a43d31e_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3c7c0a43d31e_20 "广播电视监测台（站）" "技术质量" = true := by decide
example : listedPair_3c7c0a43d31e_20 "广播电视监测台（站）" "频率规划" = true := by decide
example : listedPair_3c7c0a43d31e_20 "广播电视监测台（站）" "未列事项" = false := by decide
example : listedPair_3c7c0a43d31e_20 "未列对象" "频率规划" = false := by decide

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第二条（节选）　庐山风景名胜区（以下简称风景区）的范围按照国务院批准的《庐山风景名胜区总体规划》确定的界线坐标划定。
公共服务的适用对象、机构任务与政策范围
-/
-- 以国务院批准规划中的界线坐标为范围划定依据。第一项取「庐山风景名胜区」这类主体或条件，第二项取「庐山风景名胜区总体规划」这类对应事项。
def listedPair_7ccb75805a56_2 (scope item : String) : Bool :=
  (["庐山风景名胜区"] : List String).contains scope && (["庐山风景名胜区总体规划"] : List String).contains item
theorem rule_7ccb75805a56_2 (s i : String) :
    listedPair_7ccb75805a56_2 s i = true ↔ s ∈ (["庐山风景名胜区"] : List String) ∧ i ∈ (["庐山风景名胜区总体规划"] : List String) := by
  simp only [listedPair_7ccb75805a56_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7ccb75805a56_2 "庐山风景名胜区" "庐山风景名胜区总体规划" = true := by decide
example : listedPair_7ccb75805a56_2 "庐山风景名胜区" "庐山风景名胜区总体规划" = true := by decide
example : listedPair_7ccb75805a56_2 "庐山风景名胜区" "未列事项" = false := by decide
example : listedPair_7ccb75805a56_2 "未列对象" "庐山风景名胜区总体规划" = false := by decide

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第三条（节选）　保卫祖国、抵抗侵略是每个公民的神圣职责，依法服兵役是公民应尽的义务。
公共服务的适用对象、机构任务与政策范围
-/
-- 本条明确的公民职责。第一项取「每个公民」这类主体或条件，第二项取「保卫祖国」这类对应事项。
def listedPair_b1f4b07838ae_3 (scope item : String) : Bool :=
  (["每个公民"] : List String).contains scope && (["保卫祖国", "抵抗侵略"] : List String).contains item
theorem rule_b1f4b07838ae_3 (s i : String) :
    listedPair_b1f4b07838ae_3 s i = true ↔ s ∈ (["每个公民"] : List String) ∧ i ∈ (["保卫祖国", "抵抗侵略"] : List String) := by
  simp only [listedPair_b1f4b07838ae_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b1f4b07838ae_3 "每个公民" "保卫祖国" = true := by decide
example : listedPair_b1f4b07838ae_3 "每个公民" "抵抗侵略" = true := by decide
example : listedPair_b1f4b07838ae_3 "每个公民" "未列事项" = false := by decide
example : listedPair_b1f4b07838ae_3 "未列对象" "抵抗侵略" = false := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第三十七条（节选）　鼓励保险机构在林区推行林业有害生物灾害保险，支持林业经营者参加林业有害生物灾害保险。
公共服务的适用对象、机构任务与政策范围
-/
-- 支持参加的险种。第一项取「林业经营者」这类主体或条件，第二项取「林业有害生物灾害保险」这类对应事项。
def listedPair_bbfd0346473f_37 (scope item : String) : Bool :=
  (["林业经营者"] : List String).contains scope && (["林业有害生物灾害保险"] : List String).contains item
theorem rule_bbfd0346473f_37 (s i : String) :
    listedPair_bbfd0346473f_37 s i = true ↔ s ∈ (["林业经营者"] : List String) ∧ i ∈ (["林业有害生物灾害保险"] : List String) := by
  simp only [listedPair_bbfd0346473f_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bbfd0346473f_37 "林业经营者" "林业有害生物灾害保险" = true := by decide
example : listedPair_bbfd0346473f_37 "林业经营者" "林业有害生物灾害保险" = true := by decide
example : listedPair_bbfd0346473f_37 "林业经营者" "未列事项" = false := by decide
example : listedPair_bbfd0346473f_37 "未列对象" "林业有害生物灾害保险" = false := by decide

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第三条（节选）　本条例所称的森林种类是指《中华人民共和国森林法》规定的以下五类：（一）防护林：以防护为主要目的的森林、林木和灌木丛，包括水源涵养林，水土保持林，防风固沙林，农田、牧场防护林，护岸林，护路林；
公共服务的适用对象、机构任务与政策范围
-/
-- 限以防护为主要目的的对象。第一项取「防护林」这类主体或条件，第二项取「森林」这类对应事项。
def listedPair_9b197cccc512_3 (scope item : String) : Bool :=
  (["防护林"] : List String).contains scope && (["森林", "林木", "灌木丛"] : List String).contains item
theorem rule_9b197cccc512_3 (s i : String) :
    listedPair_9b197cccc512_3 s i = true ↔ s ∈ (["防护林"] : List String) ∧ i ∈ (["森林", "林木", "灌木丛"] : List String) := by
  simp only [listedPair_9b197cccc512_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9b197cccc512_3 "防护林" "森林" = true := by decide
example : listedPair_9b197cccc512_3 "防护林" "灌木丛" = true := by decide
example : listedPair_9b197cccc512_3 "防护林" "未列事项" = false := by decide
example : listedPair_9b197cccc512_3 "未列对象" "灌木丛" = false := by decide

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第十三条（节选）　从事水域客运、货运、旅游、餐饮娱乐、加油等经营活动的船舶和渡口的渡船，应当按照规定配备与船舶规模相适应的专职或者兼职治安保卫人员，配置应急照明、应急广播、通信、救生、治安防范等设施，设置紧急疏散指示标志，在醒目位置张贴安全须知，并保障设施正常使用。
公共服务的适用对象、机构任务与政策范围
-/
-- 相应水域经营活动船舶的公开告知要求，须在醒目位置。第一项取「客运」这类主体或条件，第二项取「张贴安全须知」这类对应事项。
def listedPair_a45a8e9afb35_13 (scope item : String) : Bool :=
  (["客运", "货运", "旅游", "餐饮娱乐", "加油"] : List String).contains scope && (["张贴安全须知"] : List String).contains item
theorem rule_a45a8e9afb35_13 (s i : String) :
    listedPair_a45a8e9afb35_13 s i = true ↔ s ∈ (["客运", "货运", "旅游", "餐饮娱乐", "加油"] : List String) ∧ i ∈ (["张贴安全须知"] : List String) := by
  simp only [listedPair_a45a8e9afb35_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a45a8e9afb35_13 "客运" "张贴安全须知" = true := by decide
example : listedPair_a45a8e9afb35_13 "加油" "张贴安全须知" = true := by decide
example : listedPair_a45a8e9afb35_13 "客运" "未列事项" = false := by decide
example : listedPair_a45a8e9afb35_13 "未列对象" "张贴安全须知" = false := by decide

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第三条（节选）　科普是公益事业，是社会主义物质文明和精神文明建设的重要内容。
公共服务的适用对象、机构任务与政策范围
-/
-- 原文对科普的定性。第一项取「科普」这类主体或条件，第二项取「公益事业」这类对应事项。
def listedPair_3e9b7ef3c1a1_3 (scope item : String) : Bool :=
  (["科普"] : List String).contains scope && (["公益事业"] : List String).contains item
theorem rule_3e9b7ef3c1a1_3 (s i : String) :
    listedPair_3e9b7ef3c1a1_3 s i = true ↔ s ∈ (["科普"] : List String) ∧ i ∈ (["公益事业"] : List String) := by
  simp only [listedPair_3e9b7ef3c1a1_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3e9b7ef3c1a1_3 "科普" "公益事业" = true := by decide
example : listedPair_3e9b7ef3c1a1_3 "科普" "公益事业" = true := by decide
example : listedPair_3e9b7ef3c1a1_3 "科普" "未列事项" = false := by decide
example : listedPair_3e9b7ef3c1a1_3 "未列对象" "公益事业" = false := by decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第七十二条（节选）　地方性法规一般称为条例、规定、办法、实施办法、规则等。
公共服务的适用对象、机构任务与政策范围
-/
-- 一般采用的名称。第一项取「地方性法规」这类主体或条件，第二项取「条例」这类对应事项。
def listedPair_797d3d25c0f4_72 (scope item : String) : Bool :=
  (["地方性法规"] : List String).contains scope && (["条例", "规定", "办法", "实施办法", "规则"] : List String).contains item
theorem rule_797d3d25c0f4_72 (s i : String) :
    listedPair_797d3d25c0f4_72 s i = true ↔ s ∈ (["地方性法规"] : List String) ∧ i ∈ (["条例", "规定", "办法", "实施办法", "规则"] : List String) := by
  simp only [listedPair_797d3d25c0f4_72, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_797d3d25c0f4_72 "地方性法规" "条例" = true := by decide
example : listedPair_797d3d25c0f4_72 "地方性法规" "规则" = true := by decide
example : listedPair_797d3d25c0f4_72 "地方性法规" "未列事项" = false := by decide
example : listedPair_797d3d25c0f4_72 "未列对象" "规则" = false := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第四条（节选）　股份合作企业以其全部资产为限对企业的债务承担责任，投资者以其入股资产对企业承担有限责任。
公共服务的适用对象、机构任务与政策范围
-/
-- 企业对自身债务承担责任的限度，不处理投资者。第一项取「股份合作企业」这类主体或条件，第二项取「全部资产」这类对应事项。
def listedPair_05dc7d1961b0_4 (scope item : String) : Bool :=
  (["股份合作企业"] : List String).contains scope && (["全部资产"] : List String).contains item
theorem rule_05dc7d1961b0_4 (s i : String) :
    listedPair_05dc7d1961b0_4 s i = true ↔ s ∈ (["股份合作企业"] : List String) ∧ i ∈ (["全部资产"] : List String) := by
  simp only [listedPair_05dc7d1961b0_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_05dc7d1961b0_4 "股份合作企业" "全部资产" = true := by decide
example : listedPair_05dc7d1961b0_4 "股份合作企业" "全部资产" = true := by decide
example : listedPair_05dc7d1961b0_4 "股份合作企业" "未列事项" = false := by decide
example : listedPair_05dc7d1961b0_4 "未列对象" "全部资产" = false := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第九条（节选）　股份合作企业可采取原有企业改组或者新组建两种方式设立。
公共服务的适用对象、机构任务与政策范围
-/
-- 企业设立的两种途径。第一项取「股份合作企业」这类主体或条件，第二项取「原有企业改组」这类对应事项。
def listedPair_05dc7d1961b0_9 (scope item : String) : Bool :=
  (["股份合作企业"] : List String).contains scope && (["原有企业改组", "新组建"] : List String).contains item
theorem rule_05dc7d1961b0_9 (s i : String) :
    listedPair_05dc7d1961b0_9 s i = true ↔ s ∈ (["股份合作企业"] : List String) ∧ i ∈ (["原有企业改组", "新组建"] : List String) := by
  simp only [listedPair_05dc7d1961b0_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_05dc7d1961b0_9 "股份合作企业" "原有企业改组" = true := by decide
example : listedPair_05dc7d1961b0_9 "股份合作企业" "新组建" = true := by decide
example : listedPair_05dc7d1961b0_9 "股份合作企业" "未列事项" = false := by decide
example : listedPair_05dc7d1961b0_9 "未列对象" "新组建" = false := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第三十三条（节选）　股份合作企业不发行股票，只发记名股权证，作为资产证明和分红依据。
公共服务的适用对象、机构任务与政策范围
-/
-- 股份合作企业所发证书的用途。第一项取「记名股权证」这类主体或条件，第二项取「资产证明」这类对应事项。
def listedPair_05dc7d1961b0_33 (scope item : String) : Bool :=
  (["记名股权证"] : List String).contains scope && (["资产证明", "分红依据"] : List String).contains item
theorem rule_05dc7d1961b0_33 (s i : String) :
    listedPair_05dc7d1961b0_33 s i = true ↔ s ∈ (["记名股权证"] : List String) ∧ i ∈ (["资产证明", "分红依据"] : List String) := by
  simp only [listedPair_05dc7d1961b0_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_05dc7d1961b0_33 "记名股权证" "资产证明" = true := by decide
example : listedPair_05dc7d1961b0_33 "记名股权证" "分红依据" = true := by decide
example : listedPair_05dc7d1961b0_33 "记名股权证" "未列事项" = false := by decide
example : listedPair_05dc7d1961b0_33 "未列对象" "分红依据" = false := by decide

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第三十六条（节选）　本条例所称近亲属范围及顺序如下：第一顺序：配偶、子女、父母；
公共服务的适用对象、机构任务与政策范围
-/
-- 近亲属的第一顺序成员。第一项取「第一顺序」这类主体或条件，第二项取「配偶」这类对应事项。
def listedPair_81daaf1c6ef2_36 (scope item : String) : Bool :=
  (["第一顺序"] : List String).contains scope && (["配偶", "子女", "父母"] : List String).contains item
theorem rule_81daaf1c6ef2_36 (s i : String) :
    listedPair_81daaf1c6ef2_36 s i = true ↔ s ∈ (["第一顺序"] : List String) ∧ i ∈ (["配偶", "子女", "父母"] : List String) := by
  simp only [listedPair_81daaf1c6ef2_36, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_81daaf1c6ef2_36 "第一顺序" "配偶" = true := by decide
example : listedPair_81daaf1c6ef2_36 "第一顺序" "父母" = true := by decide
example : listedPair_81daaf1c6ef2_36 "第一顺序" "未列事项" = false := by decide
example : listedPair_81daaf1c6ef2_36 "未列对象" "父母" = false := by decide

end LocalLaw.Supplement
