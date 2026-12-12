import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第九条（节选）　引导形成以农牧民为主体、企业带动和社会参与相结合的乡村产业发展格局，确保农牧民收入稳定增长，建设富裕乡村。
政策表述与事项
-/
def check_6de1e1ec983d_9 : Rule := ⟨"", [.guide], .none, "形成以农牧民为主体、企业带动和社会参与相结合的乡村产业发展格局，确保农牧民收入稳定增长，建设富裕乡村"⟩
theorem rule_6de1e1ec983d_9 (e : Evidence) (cs : List Claim) :
    review check_6de1e1ec983d_9 e cs = .matchesText ↔ applies check_6de1e1ec983d_9 e cs :=
  matches_iff check_6de1e1ec983d_9 e cs
example : tests check_6de1e1ec983d_9 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第十二条（节选）　各级人民政府支持乡村特色产业发展壮大，推进发展现代种植业、养殖业和农畜产品加工业，建设区域内综合性产业园区，发展高原特色农牧业全产业链。
政策表述与事项
-/
def check_6de1e1ec983d_12 : Rule := ⟨"各级人民政府", [.support], .none, "乡村特色产业发展壮大，推进发展现代种植业、养殖业和农畜产品加工业，建设区域内综合性产业园区，发展高原特色农牧业全产业链"⟩
theorem rule_6de1e1ec983d_12 (e : Evidence) (cs : List Claim) :
    review check_6de1e1ec983d_12 e cs = .matchesText ↔ applies check_6de1e1ec983d_12 e cs :=
  matches_iff check_6de1e1ec983d_12 e cs
example : tests check_6de1e1ec983d_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第十三条（节选）　支持鼓励发展家庭农牧场、农牧民专业合作社、农牧业产业化龙头企业和专业化社会化服务组织，充分发挥其服务带动作用。
政策表述与事项
-/
def check_6de1e1ec983d_13 : Rule := ⟨"", [.support, .encourage], .none, "发展家庭农牧场、农牧民专业合作社、农牧业产业化龙头企业和专业化社会化服务组织，充分发挥其服务带动作用"⟩
theorem rule_6de1e1ec983d_13 (e : Evidence) (cs : List Claim) :
    review check_6de1e1ec983d_13 e cs = .matchesText ↔ applies check_6de1e1ec983d_13 e cs :=
  matches_iff check_6de1e1ec983d_13 e cs
example : tests check_6de1e1ec983d_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第十五条（节选）　自治区鼓励推进农牧业科技创新，促进科技与产业深度融合，提升农牧业、农畜产品生产和加工机械装备水平，推进智慧农牧业、设施农牧业、农牧产品加工、绿色农牧业投入品等领域创新。
政策表述与事项
-/
def check_6de1e1ec983d_15 : Rule := ⟨"自治区", [.encourage], .none, "推进农牧业科技创新，促进科技与产业深度融合，提升农牧业、农畜产品生产和加工机械装备水平，推进智慧农牧业、设施农牧业、农牧产品加工、绿色农牧业投入品等领域创新"⟩
theorem rule_6de1e1ec983d_15 (e : Evidence) (cs : List Claim) :
    review check_6de1e1ec983d_15 e cs = .matchesText ↔ applies check_6de1e1ec983d_15 e cs :=
  matches_iff check_6de1e1ec983d_15 e cs
example : tests check_6de1e1ec983d_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第六十三条（节选）　自治区鼓励支持人民团体、社会组织、企事业单位、新闻媒体等社会各方面参与乡村振兴促进相关活动，营造实施乡村振兴战略的良好社会氛围。
政策表述与事项
-/
def check_6de1e1ec983d_63 : Rule := ⟨"自治区", [.encourage, .support], .none, "人民团体、社会组织、企事业单位、新闻媒体等社会各方面参与乡村振兴促进相关活动，营造实施乡村振兴战略的良好社会氛围"⟩
theorem rule_6de1e1ec983d_63 (e : Evidence) (cs : List Claim) :
    review check_6de1e1ec983d_63 e cs = .matchesText ↔ applies check_6de1e1ec983d_63 e cs :=
  matches_iff check_6de1e1ec983d_63 e cs
example : tests check_6de1e1ec983d_63 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第二十六条（节选）　鼓励和支持经营性人力资源服务机构通过兼并、收购、重组、联盟等方式扩大规模，优化服务，融入全国统一的人力资源市场，实现人力资源良性循环。
政策表述与事项
-/
def check_be873c80843f_26 : Rule := ⟨"", [.encourage, .support], .none, "经营性人力资源服务机构通过兼并、收购、重组、联盟等方式扩大规模，优化服务，融入全国统一的人力资源市场，实现人力资源良性循环"⟩
theorem rule_be873c80843f_26 (e : Evidence) (cs : List Claim) :
    review check_be873c80843f_26 e cs = .matchesText ↔ applies check_be873c80843f_26 e cs :=
  matches_iff check_be873c80843f_26 e cs
example : tests check_be873c80843f_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第九条（节选）　倡导自然人、法人和非法人组织优先选择人民调解方式解决民间纠纷。
政策表述与事项
-/
def check_396b79cd5006_9 : Rule := ⟨"", [.advocate], .none, "自然人、法人和非法人组织优先选择人民调解方式解决民间纠纷"⟩
theorem rule_396b79cd5006_9 (e : Evidence) (cs : List Claim) :
    review check_396b79cd5006_9 e cs = .matchesText ↔ applies check_396b79cd5006_9 e cs :=
  matches_iff check_396b79cd5006_9 e cs
example : tests check_396b79cd5006_9 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第九条（节选）　鼓励和支持县级以上人民政府及其有关部门结合实际情况，在法治框架内积极探索具体可行的优化营商环境新经验、新做法，总结推广行之有效的改革措施；
政策表述与事项
-/
def check_dcc6233eef38_9 : Rule := ⟨"", [.encourage, .support], .none, "县级以上人民政府及其有关部门结合实际情况，在法治框架内积极探索具体可行的优化营商环境新经验、新做法，总结推广行之有效的改革措施"⟩
theorem rule_dcc6233eef38_9 (e : Evidence) (cs : List Claim) :
    review check_dcc6233eef38_9 e cs = .matchesText ↔ applies check_dcc6233eef38_9 e cs :=
  matches_iff check_dcc6233eef38_9 e cs
example : tests check_dcc6233eef38_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第二十六条（节选）　支持金融机构扩大融资担保范围，为市场主体提供以应收账款、知识产权、收益权、收费权、股权、碳排放权、排污权、碳汇权益、产品订单、存货、机器设备等为融资担保物的融资担保。
政策表述与事项
-/
def check_dcc6233eef38_26 : Rule := ⟨"", [.support], .none, "金融机构扩大融资担保范围，为市场主体提供以应收账款、知识产权、收益权、收费权、股权、碳排放权、排污权、碳汇权益、产品订单、存货、机器设备等为融资担保物的融资担保"⟩
theorem rule_dcc6233eef38_26 (e : Evidence) (cs : List Claim) :
    review check_dcc6233eef38_26 e cs = .matchesText ↔ applies check_dcc6233eef38_26 e cs :=
  matches_iff check_dcc6233eef38_26 e cs
example : tests check_dcc6233eef38_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第二十条（节选）　支持通过先租赁后出让、租赁与出让相结合等方式，保障小型微型企业创业创新载体和成长型、创新型中小企业用地；
政策表述与方式
-/
def check_f0133d5db50e_20 : Rule := ⟨"", [.support], .method "通过先租赁后出让、租赁与出让相结合等方式", "保障小型微型企业创业创新载体和成长型、创新型中小企业用地"⟩
theorem rule_f0133d5db50e_20 (e : Evidence) (cs : List Claim) :
    review check_f0133d5db50e_20 e cs = .matchesText ↔ applies check_f0133d5db50e_20 e cs :=
  matches_iff check_f0133d5db50e_20 e cs
example : tests check_f0133d5db50e_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第十条（节选）　鼓励设区的市（地区）、县（区、市）人民政府开展跨区域合作，建立固体废物污染环境防治联防联控机制，统筹规划制定、设施建设、固体废物转移等工作，加强固体废物管理信息共享与联动执法，协同推进固体废物污染环境防治工作。
政策表述与事项
-/
def check_8ec04bb8721f_10 : Rule := ⟨"", [.encourage], .none, "设区的市（地区）、县（区、市）人民政府开展跨区域合作，建立固体废物污染环境防治联防联控机制，统筹规划制定、设施建设、固体废物转移等工作，加强固体废物管理信息共享与联动执法，协同推进固体废物污染环境防治工作"⟩
theorem rule_8ec04bb8721f_10 (e : Evidence) (cs : List Claim) :
    review check_8ec04bb8721f_10 e cs = .matchesText ↔ applies check_8ec04bb8721f_10 e cs :=
  matches_iff check_8ec04bb8721f_10 e cs
example : tests check_8ec04bb8721f_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第二十四条（节选）　鼓励推广交通干线辖区基层组织组织人员分段负责捡拾垃圾等有效做法，防止生活垃圾污染环境。
政策表述与事项
-/
def check_8ec04bb8721f_24 : Rule := ⟨"", [.encourage], .none, "推广交通干线辖区基层组织组织人员分段负责捡拾垃圾等有效做法，防止生活垃圾污染环境"⟩
theorem rule_8ec04bb8721f_24 (e : Evidence) (cs : List Claim) :
    review check_8ec04bb8721f_24 e cs = .matchesText ↔ applies check_8ec04bb8721f_24 e cs :=
  matches_iff check_8ec04bb8721f_24 e cs
example : tests check_8ec04bb8721f_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第二十七条（节选）　自治区鼓励采用先进技术、工艺、设备、材料和管理措施，推进建筑垃圾源头减量，推广绿色建筑设计、绿色建材选用、绿色施工和装配式建筑等新型建造方式，建立健全建筑垃圾回收利用体系。
政策表述与事项
-/
def check_8ec04bb8721f_27 : Rule := ⟨"自治区", [.encourage], .none, "采用先进技术、工艺、设备、材料和管理措施，推进建筑垃圾源头减量，推广绿色建筑设计、绿色建材选用、绿色施工和装配式建筑等新型建造方式，建立健全建筑垃圾回收利用体系"⟩
theorem rule_8ec04bb8721f_27 (e : Evidence) (cs : List Claim) :
    review check_8ec04bb8721f_27 e cs = .matchesText ↔ applies check_8ec04bb8721f_27 e cs :=
  matches_iff check_8ec04bb8721f_27 e cs
example : tests check_8ec04bb8721f_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第四十三条（节选）　自治区鼓励和支持社会力量参与固体废物污染环境防治工作，并按照有关规定给予财政、税收、价格、采购、金融、产业等政策扶持。
政策表述与事项
-/
def check_8ec04bb8721f_43 : Rule := ⟨"自治区", [.encourage, .support], .none, "社会力量参与固体废物污染环境防治工作，并按照有关规定给予财政、税收、价格、采购、金融、产业等政策扶持"⟩
theorem rule_8ec04bb8721f_43 (e : Evidence) (cs : List Claim) :
    review check_8ec04bb8721f_43 e cs = .matchesText ↔ applies check_8ec04bb8721f_43 e cs :=
  matches_iff check_8ec04bb8721f_43 e cs
example : tests check_8ec04bb8721f_43 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第五十二条（节选）　鼓励和支持社会力量参与国家固边兴边富民行动示范区创建工作，并按照有关规定给予政策扶持。
政策表述与事项
-/
def check_a6a525d62e0b_52 : Rule := ⟨"", [.encourage, .support], .none, "社会力量参与国家固边兴边富民行动示范区创建工作，并按照有关规定给予政策扶持"⟩
theorem rule_a6a525d62e0b_52 (e : Evidence) (cs : List Claim) :
    review check_a6a525d62e0b_52 e cs = .matchesText ↔ applies check_a6a525d62e0b_52 e cs :=
  matches_iff check_a6a525d62e0b_52 e cs
example : tests check_a6a525d62e0b_52 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第三十七条（节选）　鼓励文化部门和文艺工作者创作优秀生态文化产品，传播生态文化。
政策表述与事项
-/
def check_a6481f2fc140_37 : Rule := ⟨"", [.encourage], .none, "文化部门和文艺工作者创作优秀生态文化产品，传播生态文化"⟩
theorem rule_a6481f2fc140_37 (e : Evidence) (cs : List Claim) :
    review check_a6481f2fc140_37 e cs = .matchesText ↔ applies check_a6481f2fc140_37 e cs :=
  matches_iff check_a6481f2fc140_37 e cs
example : tests check_a6481f2fc140_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第三十八条（节选）　引导宗教活动方式和消费方式绿色化。
政策表述与事项
-/
def check_a6481f2fc140_38 : Rule := ⟨"", [.guide], .none, "宗教活动方式和消费方式绿色化"⟩
theorem rule_a6481f2fc140_38 (e : Evidence) (cs : List Claim) :
    review check_a6481f2fc140_38 e cs = .matchesText ↔ applies check_a6481f2fc140_38 e cs :=
  matches_iff check_a6481f2fc140_38 e cs
example : tests check_a6481f2fc140_38 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第四十七条（节选）　鼓励引导自媒体宣传生态文化，参与国家生态文明高地建设。
政策表述与事项
-/
def check_a6481f2fc140_47 : Rule := ⟨"", [.encourage, .guide], .none, "自媒体宣传生态文化，参与国家生态文明高地建设"⟩
theorem rule_a6481f2fc140_47 (e : Evidence) (cs : List Claim) :
    review check_a6481f2fc140_47 e cs = .matchesText ↔ applies check_a6481f2fc140_47 e cs :=
  matches_iff check_a6481f2fc140_47 e cs
example : tests check_a6481f2fc140_47 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第七条（节选）　自治区鼓励和支持大气污染防治科学技术研究，发挥科学技术在大气污染防治中的支撑作用。
政策表述与事项
-/
def check_1c5e40ec8ca9_7 : Rule := ⟨"自治区", [.encourage, .support], .none, "大气污染防治科学技术研究，发挥科学技术在大气污染防治中的支撑作用"⟩
theorem rule_1c5e40ec8ca9_7 (e : Evidence) (cs : List Claim) :
    review check_1c5e40ec8ca9_7 e cs = .matchesText ↔ applies check_1c5e40ec8ca9_7 e cs :=
  matches_iff check_1c5e40ec8ca9_7 e cs
example : tests check_1c5e40ec8ca9_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第十六条（节选）　自治区鼓励研究开发机构、高等院校采取转让、许可或者作价投资等方式，向企业或者其他组织转移科技成果。
政策表述与事项
-/
def check_62a7c8aac3fc_16 : Rule := ⟨"自治区", [.encourage], .none, "研究开发机构、高等院校采取转让、许可或者作价投资等方式，向企业或者其他组织转移科技成果"⟩
theorem rule_62a7c8aac3fc_16 (e : Evidence) (cs : List Claim) :
    review check_62a7c8aac3fc_16 e cs = .matchesText ↔ applies check_62a7c8aac3fc_16 e cs :=
  matches_iff check_62a7c8aac3fc_16 e cs
example : tests check_62a7c8aac3fc_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第二十六条（节选）　自治区鼓励研究开发机构、高等院校与企业相结合，联合实施科技成果转化。
政策表述与事项
-/
def check_62a7c8aac3fc_26 : Rule := ⟨"自治区", [.encourage], .none, "研究开发机构、高等院校与企业相结合，联合实施科技成果转化"⟩
theorem rule_62a7c8aac3fc_26 (e : Evidence) (cs : List Claim) :
    review check_62a7c8aac3fc_26 e cs = .matchesText ↔ applies check_62a7c8aac3fc_26 e cs :=
  matches_iff check_62a7c8aac3fc_26 e cs
example : tests check_62a7c8aac3fc_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第二十七条（节选）　自治区鼓励企业与研究开发机构、高等院校及其他组织采取联合建立研究开发平台、技术转移机构或者技术创新联盟等产学研合作方式，共同开展研究开发、成果应用与推广、标准研究与制定等活动。
政策表述与事项
-/
def check_62a7c8aac3fc_27 : Rule := ⟨"自治区", [.encourage], .none, "企业与研究开发机构、高等院校及其他组织采取联合建立研究开发平台、技术转移机构或者技术创新联盟等产学研合作方式，共同开展研究开发、成果应用与推广、标准研究与制定等活动"⟩
theorem rule_62a7c8aac3fc_27 (e : Evidence) (cs : List Claim) :
    review check_62a7c8aac3fc_27 e cs = .matchesText ↔ applies check_62a7c8aac3fc_27 e cs :=
  matches_iff check_62a7c8aac3fc_27 e cs
example : tests check_62a7c8aac3fc_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第二十九条（节选）　自治区支持企业与研究开发机构、高等院校、职业院校及培训机构联合建立学生实习实践培训基地和研究生科研实践工作机构，共同培养专业技术人才和高技能人才。
政策表述与事项
-/
def check_62a7c8aac3fc_29 : Rule := ⟨"自治区", [.support], .none, "企业与研究开发机构、高等院校、职业院校及培训机构联合建立学生实习实践培训基地和研究生科研实践工作机构，共同培养专业技术人才和高技能人才"⟩
theorem rule_62a7c8aac3fc_29 (e : Evidence) (cs : List Claim) :
    review check_62a7c8aac3fc_29 e cs = .matchesText ↔ applies check_62a7c8aac3fc_29 e cs :=
  matches_iff check_62a7c8aac3fc_29 e cs
example : tests check_62a7c8aac3fc_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第三十三条（节选）　自治区支持根据产业和区域发展需要建设公共研究开发平台，为科技成果转化提供技术集成、共性技术研究开发、中间试验和工业性试验、科技成果系统化和工程化开发、技术推广与示范等服务。
政策表述与事项
-/
def check_62a7c8aac3fc_33 : Rule := ⟨"自治区", [.support], .none, "根据产业和区域发展需要建设公共研究开发平台，为科技成果转化提供技术集成、共性技术研究开发、中间试验和工业性试验、科技成果系统化和工程化开发、技术推广与示范等服务"⟩
theorem rule_62a7c8aac3fc_33 (e : Evidence) (cs : List Claim) :
    review check_62a7c8aac3fc_33 e cs = .matchesText ↔ applies check_62a7c8aac3fc_33 e cs :=
  matches_iff check_62a7c8aac3fc_33 e cs
example : tests check_62a7c8aac3fc_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第三十八条（节选）　自治区鼓励保险机构开发符合科技成果转化特点的保险品种，为科技成果转化提供保险服务。
政策表述与事项
-/
def check_62a7c8aac3fc_38 : Rule := ⟨"自治区", [.encourage], .none, "保险机构开发符合科技成果转化特点的保险品种，为科技成果转化提供保险服务"⟩
theorem rule_62a7c8aac3fc_38 (e : Evidence) (cs : List Claim) :
    review check_62a7c8aac3fc_38 e cs = .matchesText ↔ applies check_62a7c8aac3fc_38 e cs :=
  matches_iff check_62a7c8aac3fc_38 e cs
example : tests check_62a7c8aac3fc_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第七条（节选）　鼓励符合条件的农村集体经济组织、供销合作社、家庭农牧场、农牧企业、农牧科学研究单位和农牧科技服务组织等，以及从事农牧业生产、经营、服务的人员加入农牧民专业合作社。
政策表述与资格
-/
def check_d65b11640eb8_7 : Rule := ⟨"", [.encourage], .qualification "符合条件的", "农村集体经济组织、供销合作社、家庭农牧场、农牧企业、农牧科学研究单位和农牧科技服务组织等，以及从事农牧业生产、经营、服务的人员加入农牧民专业合作社"⟩
theorem rule_d65b11640eb8_7 (e : Evidence) (cs : List Claim) :
    review check_d65b11640eb8_7 e cs = .matchesText ↔ applies check_d65b11640eb8_7 e cs :=
  matches_iff check_d65b11640eb8_7 e cs
example : tests check_d65b11640eb8_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第三十条（节选）　鼓励和支持农牧民专业合作社开展绿色食品、有机农畜产品认证，加强地理标志产品保护和商标注册，强化品牌营销推介，创建具有地方特色的农畜产品、农村民间工艺品品牌。
政策表述与事项
-/
def check_d65b11640eb8_30 : Rule := ⟨"", [.encourage, .support], .none, "农牧民专业合作社开展绿色食品、有机农畜产品认证，加强地理标志产品保护和商标注册，强化品牌营销推介，创建具有地方特色的农畜产品、农村民间工艺品品牌"⟩
theorem rule_d65b11640eb8_30 (e : Evidence) (cs : List Claim) :
    review check_d65b11640eb8_30 e cs = .matchesText ↔ applies check_d65b11640eb8_30 e cs :=
  matches_iff check_d65b11640eb8_30 e cs
example : tests check_d65b11640eb8_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第三十一条（节选）　鼓励农牧民专业合作社根据发展需要，自愿建立联合社，实现生产、加工、销售一体化发展，扩大生产、经营和服务规模，提高市场竞争力。
政策表述与事项
-/
def check_d65b11640eb8_31 : Rule := ⟨"", [.encourage], .none, "农牧民专业合作社根据发展需要，自愿建立联合社，实现生产、加工、销售一体化发展，扩大生产、经营和服务规模，提高市场竞争力"⟩
theorem rule_d65b11640eb8_31 (e : Evidence) (cs : List Claim) :
    review check_d65b11640eb8_31 e cs = .matchesText ↔ applies check_d65b11640eb8_31 e cs :=
  matches_iff check_d65b11640eb8_31 e cs
example : tests check_d65b11640eb8_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第三十二条（节选）　鼓励农牧民专业合作社与供销合作社、农村集体经济组织、家庭农牧场、相关企业等整合资源、优势互补，融合发展。
政策表述与事项
-/
def check_d65b11640eb8_32 : Rule := ⟨"", [.encourage], .none, "农牧民专业合作社与供销合作社、农村集体经济组织、家庭农牧场、相关企业等整合资源、优势互补，融合发展"⟩
theorem rule_d65b11640eb8_32 (e : Evidence) (cs : List Claim) :
    review check_d65b11640eb8_32 e cs = .matchesText ↔ applies check_d65b11640eb8_32 e cs :=
  matches_iff check_d65b11640eb8_32 e cs
example : tests check_d65b11640eb8_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第三十五条（节选）　鼓励金融机构结合农牧民专业合作社实际，创新金融产品和服务模式，为农牧民专业合作社及其成员提供金融服务。
政策表述与事项
-/
def check_d65b11640eb8_35 : Rule := ⟨"", [.encourage], .none, "金融机构结合农牧民专业合作社实际，创新金融产品和服务模式，为农牧民专业合作社及其成员提供金融服务"⟩
theorem rule_d65b11640eb8_35 (e : Evidence) (cs : List Claim) :
    review check_d65b11640eb8_35 e cs = .matchesText ↔ applies check_d65b11640eb8_35 e cs :=
  matches_iff check_d65b11640eb8_35 e cs
example : tests check_d65b11640eb8_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第三十六条（节选）　鼓励各类保险机构按照国家有关规定，开展农牧业政策性保险业务，开发具有针对性的保险产品，在产品生产、加工、储藏、运输、销售和农牧业机械作业等环节为农牧民专业合作社提供保险服务，增强农牧民专业合作社抵御风险的能力。
政策表述与事项
-/
def check_d65b11640eb8_36 : Rule := ⟨"", [.encourage], .none, "各类保险机构按照国家有关规定，开展农牧业政策性保险业务，开发具有针对性的保险产品，在产品生产、加工、储藏、运输、销售和农牧业机械作业等环节为农牧民专业合作社提供保险服务，增强农牧民专业合作社抵御风险的能力"⟩
theorem rule_d65b11640eb8_36 (e : Evidence) (cs : List Claim) :
    review check_d65b11640eb8_36 e cs = .matchesText ↔ applies check_d65b11640eb8_36 e cs :=
  matches_iff check_d65b11640eb8_36 e cs
example : tests check_d65b11640eb8_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第十七条（节选）　鼓励和支持社会力量开展家庭教育服务，发挥妇女在弘扬家庭美德、树立良好家风方面的独特作用。
政策表述与事项
-/
def check_c06d4353a3e2_17 : Rule := ⟨"", [.encourage, .support], .none, "社会力量开展家庭教育服务，发挥妇女在弘扬家庭美德、树立良好家风方面的独特作用"⟩
theorem rule_c06d4353a3e2_17 (e : Evidence) (cs : List Claim) :
    review check_c06d4353a3e2_17 e cs = .matchesText ↔ applies check_c06d4353a3e2_17 e cs :=
  matches_iff check_c06d4353a3e2_17 e cs
example : tests check_c06d4353a3e2_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第十五条（节选）　自治区鼓励发展服务业、特色民族产业和劳动密集型产业，在财政、金融、税费、投资等方面给予扶持，促进经济发展，扩大就业规模。
政策表述与事项
-/
def check_c2c340bb3ca0_15 : Rule := ⟨"自治区", [.encourage], .none, "发展服务业、特色民族产业和劳动密集型产业，在财政、金融、税费、投资等方面给予扶持，促进经济发展，扩大就业规模"⟩
theorem rule_c2c340bb3ca0_15 (e : Evidence) (cs : List Claim) :
    review check_c2c340bb3ca0_15 e cs = .matchesText ↔ applies check_c2c340bb3ca0_15 e cs :=
  matches_iff check_c2c340bb3ca0_15 e cs
example : tests check_c2c340bb3ca0_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第八条（节选）　各级人民政府支持车载工会巡回服务站和工会数字化建设，推进智慧工会与各级政务服务网互联互通。
政策表述与事项
-/
def check_6b3e1c481ee2_8 : Rule := ⟨"各级人民政府", [.support], .none, "车载工会巡回服务站和工会数字化建设，推进智慧工会与各级政务服务网互联互通"⟩
theorem rule_6b3e1c481ee2_8 (e : Evidence) (cs : List Claim) :
    review check_6b3e1c481ee2_8 e cs = .matchesText ↔ applies check_6b3e1c481ee2_8 e cs :=
  matches_iff check_6b3e1c481ee2_8 e cs
example : tests check_6b3e1c481ee2_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第三十五条（节选）　自治区鼓励、支持和引导人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务。
政策表述与事项
-/
def check_4bf38e4a815f_35 : Rule := ⟨"自治区", [.encourage, .support, .guide], .none, "人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务"⟩
theorem rule_4bf38e4a815f_35 (e : Evidence) (cs : List Claim) :
    review check_4bf38e4a815f_35 e cs = .matchesText ↔ applies check_4bf38e4a815f_35 e cs :=
  matches_iff check_4bf38e4a815f_35 e cs
example : tests check_4bf38e4a815f_35 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第五十五条（节选）　鼓励和支持人民团体、企业事业单位、社会组织参与建设未成年人保护服务平台、服务热线、服务站点，提供未成年人保护方面的咨询、帮助。
政策表述与事项
-/
def check_4bf38e4a815f_55 : Rule := ⟨"", [.encourage, .support], .none, "人民团体、企业事业单位、社会组织参与建设未成年人保护服务平台、服务热线、服务站点，提供未成年人保护方面的咨询、帮助"⟩
theorem rule_4bf38e4a815f_55 (e : Evidence) (cs : List Claim) :
    review check_4bf38e4a815f_55 e cs = .matchesText ↔ applies check_4bf38e4a815f_55 e cs :=
  matches_iff check_4bf38e4a815f_55 e cs
example : tests check_4bf38e4a815f_55 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第五十九条（节选）　鼓励支持社会组织、社会工作者、法律工作者、医护工作者等社会力量积极参与留守未成年人、困境未成年人等特殊群体的关爱保护工作，为其提供物资捐赠、生活照料、心理辅导、法律援助、送医护理等多样化服务。
政策表述与事项
-/
def check_4bf38e4a815f_59 : Rule := ⟨"", [.encourage, .support], .none, "社会组织、社会工作者、法律工作者、医护工作者等社会力量积极参与留守未成年人、困境未成年人等特殊群体的关爱保护工作，为其提供物资捐赠、生活照料、心理辅导、法律援助、送医护理等多样化服务"⟩
theorem rule_4bf38e4a815f_59 (e : Evidence) (cs : List Claim) :
    review check_4bf38e4a815f_59 e cs = .matchesText ↔ applies check_4bf38e4a815f_59 e cs :=
  matches_iff check_4bf38e4a815f_59 e cs
example : tests check_4bf38e4a815f_59 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第八条（节选）　自治区鼓励和支持林业科学研究，推广适用高寒、高海拔地区先进的林业技术，促进科技成果转化，发挥科技在森林生态保护修复中的支撑作用。
政策表述与事项
-/
def check_e48b5233847f_8 : Rule := ⟨"自治区", [.encourage, .support], .none, "林业科学研究，推广适用高寒、高海拔地区先进的林业技术，促进科技成果转化，发挥科技在森林生态保护修复中的支撑作用"⟩
theorem rule_e48b5233847f_8 (e : Evidence) (cs : List Claim) :
    review check_e48b5233847f_8 e cs = .matchesText ↔ applies check_e48b5233847f_8 e cs :=
  matches_iff check_e48b5233847f_8 e cs
example : tests check_e48b5233847f_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第四十二条（节选）　自治区鼓励开展森林生态产品价值核算和林业碳汇交易，促进生态产品价值实现。
政策表述与事项
-/
def check_e48b5233847f_42 : Rule := ⟨"自治区", [.encourage], .none, "开展森林生态产品价值核算和林业碳汇交易，促进生态产品价值实现"⟩
theorem rule_e48b5233847f_42 (e : Evidence) (cs : List Claim) :
    review check_e48b5233847f_42 e cs = .matchesText ↔ applies check_e48b5233847f_42 e cs :=
  matches_iff check_e48b5233847f_42 e cs
example : tests check_e48b5233847f_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第二十六条（节选）　自治区鼓励和支持普通高等学校开办特殊教育专业或特殊教育课程，开展特殊教育师资的培养和培训，提高特殊教育师资队伍素质。
政策表述与事项
-/
def check_1dfd55235607_26 : Rule := ⟨"自治区", [.encourage, .support], .none, "普通高等学校开办特殊教育专业或特殊教育课程，开展特殊教育师资的培养和培训，提高特殊教育师资队伍素质"⟩
theorem rule_1dfd55235607_26 (e : Evidence) (cs : List Claim) :
    review check_1dfd55235607_26 e cs = .matchesText ↔ applies check_1dfd55235607_26 e cs :=
  matches_iff check_1dfd55235607_26 e cs
example : tests check_1dfd55235607_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第三条（节选）　鼓励、支持母婴保健知识的宣传和教育，加强母婴保健领域的科学研究，推广先进、实用的母婴保健技术，普及母婴保健科学知识。
政策表述与事项
-/
def check_2d3f842df26e_3 : Rule := ⟨"", [.encourage, .support], .none, "母婴保健知识的宣传和教育，加强母婴保健领域的科学研究，推广先进、实用的母婴保健技术，普及母婴保健科学知识"⟩
theorem rule_2d3f842df26e_3 (e : Evidence) (cs : List Claim) :
    review check_2d3f842df26e_3 e cs = .matchesText ↔ applies check_2d3f842df26e_3 e cs :=
  matches_iff check_2d3f842df26e_3 e cs
example : tests check_2d3f842df26e_3 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第六条（节选）　自治区鼓励单位和个人充分利用适于养殖的水域、滩涂，发展水产养殖业。
政策表述与事项
-/
def check_aa2f8c3a4e9c_6 : Rule := ⟨"自治区", [.encourage], .none, "单位和个人充分利用适于养殖的水域、滩涂，发展水产养殖业"⟩
theorem rule_aa2f8c3a4e9c_6 (e : Evidence) (cs : List Claim) :
    review check_aa2f8c3a4e9c_6 e cs = .matchesText ↔ applies check_aa2f8c3a4e9c_6 e cs :=
  matches_iff check_aa2f8c3a4e9c_6 e cs
example : tests check_aa2f8c3a4e9c_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第三十五条（节选）　县级以上人民政府支持发展现代畜禽养殖业和畜禽产品加工业，建设区域内综合性产业园区，发展畜禽全产业链。
政策表述与事项
-/
def check_ba9b2324490a_35 : Rule := ⟨"县级以上人民政府", [.support], .none, "发展现代畜禽养殖业和畜禽产品加工业，建设区域内综合性产业园区，发展畜禽全产业链"⟩
theorem rule_ba9b2324490a_35 (e : Evidence) (cs : List Claim) :
    review check_ba9b2324490a_35 e cs = .matchesText ↔ applies check_ba9b2324490a_35 e cs :=
  matches_iff check_ba9b2324490a_35 e cs
example : tests check_ba9b2324490a_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第四十一条（节选）　鼓励社会资本投资畜牧业，建立畜牧业多元化融资渠道。
政策表述与事项
-/
def check_ba9b2324490a_41 : Rule := ⟨"", [.encourage], .none, "社会资本投资畜牧业，建立畜牧业多元化融资渠道"⟩
theorem rule_ba9b2324490a_41 (e : Evidence) (cs : List Claim) :
    review check_ba9b2324490a_41 e cs = .matchesText ↔ applies check_ba9b2324490a_41 e cs :=
  matches_iff check_ba9b2324490a_41 e cs
example : tests check_ba9b2324490a_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第十四条（节选）　自治区鼓励企业、科学技术研究开发机构、高等学校和其他组织以合作开发、委托开发、组建产学研联合体、建立创新联盟等多种形式开展协同创新，提升产业技术创新能力，提高科技成果转移转化成效。
政策表述与事项
-/
def check_54079843570b_14 : Rule := ⟨"自治区", [.encourage], .none, "企业、科学技术研究开发机构、高等学校和其他组织以合作开发、委托开发、组建产学研联合体、建立创新联盟等多种形式开展协同创新，提升产业技术创新能力，提高科技成果转移转化成效"⟩
theorem rule_54079843570b_14 (e : Evidence) (cs : List Claim) :
    review check_54079843570b_14 e cs = .matchesText ↔ applies check_54079843570b_14 e cs :=
  matches_iff check_54079843570b_14 e cs
example : tests check_54079843570b_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第十六条（节选）　自治区鼓励创办从事技术评估、技术经纪和创新创业服务等活动的中介服务机构，培育和发展技术市场，建设面向全国的技术转移中心，完善技术交易服务体系和创新创业服务体系，推动技术要素市场化流动。
政策表述与事项
-/
def check_54079843570b_16 : Rule := ⟨"自治区", [.encourage], .none, "创办从事技术评估、技术经纪和创新创业服务等活动的中介服务机构，培育和发展技术市场，建设面向全国的技术转移中心，完善技术交易服务体系和创新创业服务体系，推动技术要素市场化流动"⟩
theorem rule_54079843570b_16 (e : Evidence) (cs : List Claim) :
    review check_54079843570b_16 e cs = .matchesText ↔ applies check_54079843570b_16 e cs :=
  matches_iff check_54079843570b_16 e cs
example : tests check_54079843570b_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第五条（节选）　自治区鼓励科技人员开展草原科学研究和技术服务，指导农牧民进行草原建设、保护与合理利用。
政策表述与事项
-/
def check_8d22e6f31869_5 : Rule := ⟨"自治区", [.encourage], .none, "科技人员开展草原科学研究和技术服务，指导农牧民进行草原建设、保护与合理利用"⟩
theorem rule_8d22e6f31869_5 (e : Evidence) (cs : List Claim) :
    review check_8d22e6f31869_5 e cs = .matchesText ↔ applies check_8d22e6f31869_5 e cs :=
  matches_iff check_8d22e6f31869_5 e cs
example : tests check_8d22e6f31869_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第六条（节选）　鼓励和支持基层群众性自治组织、社会组织、生态环境保护志愿者开展生态保护法律法规和科学知识宣传普及工作，营造保护生态的良好氛围。
政策表述与事项
-/
def check_ded72bf6e466_6 : Rule := ⟨"", [.encourage, .support], .none, "基层群众性自治组织、社会组织、生态环境保护志愿者开展生态保护法律法规和科学知识宣传普及工作，营造保护生态的良好氛围"⟩
theorem rule_ded72bf6e466_6 (e : Evidence) (cs : List Claim) :
    review check_ded72bf6e466_6 e cs = .matchesText ↔ applies check_ded72bf6e466_6 e cs :=
  matches_iff check_ded72bf6e466_6 e cs
example : tests check_ded72bf6e466_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第四十条（节选）　自治区鼓励生态受益地区与生态保护地区建立生态保护补偿机制，开展地区间横向生态保护补偿。
政策表述与事项
-/
def check_ded72bf6e466_40 : Rule := ⟨"自治区", [.encourage], .none, "生态受益地区与生态保护地区建立生态保护补偿机制，开展地区间横向生态保护补偿"⟩
theorem rule_ded72bf6e466_40 (e : Evidence) (cs : List Claim) :
    review check_ded72bf6e466_40 e cs = .matchesText ↔ applies check_ded72bf6e466_40 e cs :=
  matches_iff check_ded72bf6e466_40 e cs
example : tests check_ded72bf6e466_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第四十一条（节选）　自治区鼓励金融机构加大金融产品和服务创新，满足生态保护修复等项目的多样化融资需求。
政策表述与事项
-/
def check_ded72bf6e466_41 : Rule := ⟨"自治区", [.encourage], .none, "金融机构加大金融产品和服务创新，满足生态保护修复等项目的多样化融资需求"⟩
theorem rule_ded72bf6e466_41 (e : Evidence) (cs : List Claim) :
    review check_ded72bf6e466_41 e cs = .matchesText ↔ applies check_ded72bf6e466_41 e cs :=
  matches_iff check_ded72bf6e466_41 e cs
example : tests check_ded72bf6e466_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第十一条（节选）　自治区鼓励公民、法人和其他组织依法捐赠非物质文化遗产保护资金，以用于非物质文化遗产保护、保存工作。
政策表述与事项
-/
def check_2f78473c90f6_11 : Rule := ⟨"自治区", [.encourage], .none, "公民、法人和其他组织依法捐赠非物质文化遗产保护资金，以用于非物质文化遗产保护、保存工作"⟩
theorem rule_2f78473c90f6_11 (e : Evidence) (cs : List Claim) :
    review check_2f78473c90f6_11 e cs = .matchesText ↔ applies check_2f78473c90f6_11 e cs :=
  matches_iff check_2f78473c90f6_11 e cs
example : tests check_2f78473c90f6_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第十二条（节选）　自治区鼓励和支持公民、法人和其他组织参与非物质文化遗产保护、传承、传播工作，并对作出显著贡献的组织和个人给予表彰和奖励。
政策表述与事项
-/
def check_2f78473c90f6_12 : Rule := ⟨"自治区", [.encourage, .support], .none, "公民、法人和其他组织参与非物质文化遗产保护、传承、传播工作，并对作出显著贡献的组织和个人给予表彰和奖励"⟩
theorem rule_2f78473c90f6_12 (e : Evidence) (cs : List Claim) :
    review check_2f78473c90f6_12 e cs = .matchesText ↔ applies check_2f78473c90f6_12 e cs :=
  matches_iff check_2f78473c90f6_12 e cs
example : tests check_2f78473c90f6_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第四十条（节选）　鼓励和支持公民、法人和其他组织依法设立非物质文化遗产专题博物馆、展示场所和传承场所，展示和传承非物质文化遗产代表性项目。
政策表述与事项
-/
def check_2f78473c90f6_40 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织依法设立非物质文化遗产专题博物馆、展示场所和传承场所，展示和传承非物质文化遗产代表性项目"⟩
theorem rule_2f78473c90f6_40 (e : Evidence) (cs : List Claim) :
    review check_2f78473c90f6_40 e cs = .matchesText ↔ applies check_2f78473c90f6_40 e cs :=
  matches_iff check_2f78473c90f6_40 e cs
example : tests check_2f78473c90f6_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第四十一条（节选）　鼓励和支持公民、法人和其他组织合理利用非物质文化遗产代表性项目，开发具有市场潜力的文化产品和文化服务。
政策表述与事项
-/
def check_2f78473c90f6_41 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织合理利用非物质文化遗产代表性项目，开发具有市场潜力的文化产品和文化服务"⟩
theorem rule_2f78473c90f6_41 (e : Evidence) (cs : List Claim) :
    review check_2f78473c90f6_41 e cs = .matchesText ↔ applies check_2f78473c90f6_41 e cs :=
  matches_iff check_2f78473c90f6_41 e cs
example : tests check_2f78473c90f6_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第六十六条（节选）　鼓励村（居）民委员会、宗教活动场所管理组织通过村规民约、居民公约、寺规僧约、业主公约等形式，明确、细化有关平安建设权利义务以及行为守则；
政策表述与事项
-/
def check_80f33d97f99c_66 : Rule := ⟨"", [.encourage], .none, "村（居）民委员会、宗教活动场所管理组织通过村规民约、居民公约、寺规僧约、业主公约等形式，明确、细化有关平安建设权利义务以及行为守则"⟩
theorem rule_80f33d97f99c_66 (e : Evidence) (cs : List Claim) :
    review check_80f33d97f99c_66 e cs = .matchesText ↔ applies check_80f33d97f99c_66 e cs :=
  matches_iff check_80f33d97f99c_66 e cs
example : tests check_80f33d97f99c_66 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第二十三条（节选）　支持依法开展碳排放权交易，获取碳汇收益。
政策表述与事项
-/
def check_c480ad08e44b_23 : Rule := ⟨"", [.support], .none, "依法开展碳排放权交易，获取碳汇收益"⟩
theorem rule_c480ad08e44b_23 (e : Evidence) (cs : List Claim) :
    review check_c480ad08e44b_23 e cs = .matchesText ↔ applies check_c480ad08e44b_23 e cs :=
  matches_iff check_c480ad08e44b_23 e cs
example : tests check_c480ad08e44b_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第二十七条（节选）　鼓励将民族团结进步相关内容纳入行业守则、规章制度，开展讲座、演出、展览、体育等形式的文化交流。
政策表述与事项
-/
def check_a8e2555458c8_27 : Rule := ⟨"", [.encourage], .none, "将民族团结进步相关内容纳入行业守则、规章制度，开展讲座、演出、展览、体育等形式的文化交流"⟩
theorem rule_a8e2555458c8_27 (e : Evidence) (cs : List Claim) :
    review check_a8e2555458c8_27 e cs = .matchesText ↔ applies check_a8e2555458c8_27 e cs :=
  matches_iff check_a8e2555458c8_27 e cs
example : tests check_a8e2555458c8_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第十六条（节选）　鼓励国家机关、社会团体、企业事业单位和其他组织组建本单位普法志愿队伍，组织开展法治宣传教育活动。
政策表述与事项
-/
def check_ea614c42eb4b_16 : Rule := ⟨"", [.encourage], .none, "国家机关、社会团体、企业事业单位和其他组织组建本单位普法志愿队伍，组织开展法治宣传教育活动"⟩
theorem rule_ea614c42eb4b_16 (e : Evidence) (cs : List Claim) :
    review check_ea614c42eb4b_16 e cs = .matchesText ↔ applies check_ea614c42eb4b_16 e cs :=
  matches_iff check_ea614c42eb4b_16 e cs
example : tests check_ea614c42eb4b_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第八条（节选）　自治区鼓励测绘科学技术创新和进步，推动测绘领域军民融合，推进地理信息资源共建共享，促进测绘成果的应用。
政策表述与事项
-/
def check_b60c080c7ac0_8 : Rule := ⟨"自治区", [.encourage], .none, "测绘科学技术创新和进步，推动测绘领域军民融合，推进地理信息资源共建共享，促进测绘成果的应用"⟩
theorem rule_b60c080c7ac0_8 (e : Evidence) (cs : List Claim) :
    review check_b60c080c7ac0_8 e cs = .matchesText ↔ applies check_b60c080c7ac0_8 e cs :=
  matches_iff check_b60c080c7ac0_8 e cs
example : tests check_b60c080c7ac0_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第十条（节选）　鼓励国家机关、企业事业单位及社会组织和个人向见义勇为基金会或者见义勇为人员及其近亲属进行捐赠或者捐助，提供志愿服务。
政策表述与事项
-/
def check_9964549933cd_10 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位及社会组织和个人向见义勇为基金会或者见义勇为人员及其近亲属进行捐赠或者捐助，提供志愿服务"⟩
theorem rule_9964549933cd_10 (e : Evidence) (cs : List Claim) :
    review check_9964549933cd_10 e cs = .matchesText ↔ applies check_9964549933cd_10 e cs :=
  matches_iff check_9964549933cd_10 e cs
example : tests check_9964549933cd_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第七条（节选）　自治区鼓励和支持多种所有制的快递企业开展快递业务，满足社会各方面的需要。
政策表述与事项
-/
def check_0d2d1d5d9e34_7 : Rule := ⟨"自治区", [.encourage, .support], .none, "多种所有制的快递企业开展快递业务，满足社会各方面的需要"⟩
theorem rule_0d2d1d5d9e34_7 (e : Evidence) (cs : List Claim) :
    review check_0d2d1d5d9e34_7 e cs = .matchesText ↔ applies check_0d2d1d5d9e34_7 e cs :=
  matches_iff check_0d2d1d5d9e34_7 e cs
example : tests check_0d2d1d5d9e34_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第十七条（节选）　鼓励企业、事业、机关、社会团体和邮电部门采取联合投资、联合建设等多种形式，合作发展邮电通信事业。
政策表述与事项
-/
def check_c351da1cef2c_17 : Rule := ⟨"", [.encourage], .none, "企业、事业、机关、社会团体和邮电部门采取联合投资、联合建设等多种形式，合作发展邮电通信事业"⟩
theorem rule_c351da1cef2c_17 (e : Evidence) (cs : List Claim) :
    review check_c351da1cef2c_17 e cs = .matchesText ↔ applies check_c351da1cef2c_17 e cs :=
  matches_iff check_c351da1cef2c_17 e cs
example : tests check_c351da1cef2c_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第七条（节选）　自治区鼓励和支持防雷减灾的科学技术研究和开发，推广应用防雷科技研究成果，加强防雷标准化工作，提高防雷技术水平。
政策表述与事项
-/
def check_67c3ed3cee5e_7 : Rule := ⟨"自治区", [.encourage, .support], .none, "防雷减灾的科学技术研究和开发，推广应用防雷科技研究成果，加强防雷标准化工作，提高防雷技术水平"⟩
theorem rule_67c3ed3cee5e_7 (e : Evidence) (cs : List Claim) :
    review check_67c3ed3cee5e_7 e cs = .matchesText ↔ applies check_67c3ed3cee5e_7 e cs :=
  matches_iff check_67c3ed3cee5e_7 e cs
example : tests check_67c3ed3cee5e_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
