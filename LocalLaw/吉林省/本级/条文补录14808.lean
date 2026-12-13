import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第二十三条（节选）　省外地方金融组织在本省设立分支机构开展业务活动的，应当依法经省人民政府地方金融监督管理部门批准，并按照规定报告相关事项，接受监督管理；本省地方金融组织在省外设立分支机构的，应当自分支机构设立之日起三十日内，将有关情况报告省人民政府地方金融监督管理部门。
两处明示条件及对应事项核对
-/
def check_3654ed5b08b4_23 : Rule :=
  ⟨"省外地方金融组织在本省设立分支机构开展业务活动的", "应当依法经省人民政府地方金融监督管理部门批准，并按照规定报告相关事项，接受监督管理", "本省地方金融组织在省外设立分支机构的", "应当自分支机构设立之日起三十日内，将有关情况报告省人民政府地方金融监督管理部门", .independent⟩
theorem rule_3654ed5b08b4_23 (e : Evidence) :
    ((review check_3654ed5b08b4_23 e).1 = .refer check_3654ed5b08b4_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3654ed5b08b4_23.first = .yes) ∧
    ((review check_3654ed5b08b4_23 e).2 = .refer check_3654ed5b08b4_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3654ed5b08b4_23.second = .yes ∧ additional check_3654ed5b08b4_23 e = .yes) :=
  review_iff check_3654ed5b08b4_23 e
set_option maxRecDepth 4096 in
example : tests check_3654ed5b08b4_23 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第三十三条（节选）　对道路交通有不利影响的，应当提出改进措施，消除不利影响；对道路交通有重大不利影响，又无法消除的，不予批准建设。
两处明示条件及对应事项核对
-/
def check_cf489207f45e_33 : Rule :=
  ⟨"对道路交通有不利影响的", "应当提出改进措施，消除不利影响", "对道路交通有重大不利影响，又无法消除的", "不予批准建设", .independent⟩
theorem rule_cf489207f45e_33 (e : Evidence) :
    ((review check_cf489207f45e_33 e).1 = .refer check_cf489207f45e_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cf489207f45e_33.first = .yes) ∧
    ((review check_cf489207f45e_33 e).2 = .refer check_cf489207f45e_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cf489207f45e_33.second = .yes ∧ additional check_cf489207f45e_33 e = .yes) :=
  review_iff check_cf489207f45e_33 e
set_option maxRecDepth 4096 in
example : tests check_cf489207f45e_33 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
