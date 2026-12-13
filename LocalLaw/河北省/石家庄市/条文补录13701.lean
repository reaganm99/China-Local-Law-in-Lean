import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《石家庄市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801
原文节选
第十二条（节选）　对不履行职责的，由其所在单位或上级主管部门给予批评教育或行政处分；对玩忽职守、滥用职权、徇私舞弊构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_454495fa6375_12 : Rule :=
  ⟨"对不履行职责的", "由其所在单位或上级主管部门给予批评教育或行政处分", .discipline⟩
theorem rule_454495fa6375_12 (e : Evidence) :
    inspectCase check_454495fa6375_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_454495fa6375_12.situation = .yes ∧ e.responseScope check_454495fa6375_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_454495fa6375_12.branch e = .yes ∧
    e.record check_454495fa6375_12.branch check_454495fa6375_12.response = .yes :=
  documented_iff check_454495fa6375_12 e
example : tests check_454495fa6375_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第二十五条（节选）　违反本条例规定，应当处罚的其他不文明行为，由有关行政执法部门依照法律、法规规定予以处罚。
处罚条件及认定核对
-/
def check_c660a187536d_25 : Rule :=
  ⟨"违反本条例规定", "应当处罚的其他不文明行为，由有关行政执法部门依照法律、法规规定予以处罚", .impose⟩
theorem rule_c660a187536d_25 (e : Evidence) :
    inspectCase check_c660a187536d_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c660a187536d_25.situation = .yes ∧ e.responseScope check_c660a187536d_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c660a187536d_25.branch e = .yes ∧
    e.record check_c660a187536d_25.branch check_c660a187536d_25.response = .yes :=
  documented_iff check_c660a187536d_25 e
example : tests check_c660a187536d_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第二十二条（节选）　违反本条例第十二条第二项至第十一项规定之一的，按照《中华人民共和国水污染防治法》的相关规定予以处罚。
处理依据转引核对
-/
def check_4af2a121340d_22 : Rule :=
  ⟨"违反本条例第十二条第二项至第十一项规定之一的", "按照《中华人民共和国水污染防治法》的相关规定予以处罚", .refer⟩
theorem rule_4af2a121340d_22 (e : Evidence) :
    inspectCase check_4af2a121340d_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4af2a121340d_22.situation = .yes ∧ e.responseScope check_4af2a121340d_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4af2a121340d_22.branch e = .yes ∧
    e.record check_4af2a121340d_22.branch check_4af2a121340d_22.response = .yes :=
  documented_iff check_4af2a121340d_22 e
example : tests check_4af2a121340d_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第四十四条（节选）　违反本条例第二十五条第（五）、（六）项规定的，按照《中华人民共和国水污染防治法》等法律法规的规定处罚。
处理依据转引核对
-/
def check_9f9076951686_44 : Rule :=
  ⟨"违反本条例第二十五条第（五）、（六）项规定的", "按照《中华人民共和国水污染防治法》等法律法规的规定处罚", .refer⟩
theorem rule_9f9076951686_44 (e : Evidence) :
    inspectCase check_9f9076951686_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9f9076951686_44.situation = .yes ∧ e.responseScope check_9f9076951686_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9f9076951686_44.branch e = .yes ∧
    e.record check_9f9076951686_44.branch check_9f9076951686_44.response = .yes :=
  documented_iff check_9f9076951686_44 e
example : tests check_9f9076951686_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第五十四条（节选）　违反本条例第三十三条第一款规定，产生、收集厨余垃圾的单位和其他生产经营者未将厨余垃圾交由具备相应资质条件的单位进行无害化处理的，由生活垃圾分类主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得；个人有该项行为的，责令改正，处一百元以上五百元以下的罚款，没收违法所得。
责令事项及前提核对
-/
def check_675c1008128c_54 : Rule :=
  ⟨"违反本条例第三十三条第一款规定，产生、收集厨余垃圾的单位和其他生产经营者未将厨余垃圾交由具备相应资质条件的单位进行无害化处理的", "由生活垃圾分类主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得", .rectify⟩
theorem rule_675c1008128c_54 (e : Evidence) :
    inspectCase check_675c1008128c_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_675c1008128c_54.situation = .yes ∧ e.responseScope check_675c1008128c_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_675c1008128c_54.branch e = .yes ∧
    e.record check_675c1008128c_54.branch check_675c1008128c_54.response = .yes :=
  documented_iff check_675c1008128c_54 e
example : tests check_675c1008128c_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第三十五条（节选）　公民、法人或者其他组织因违反本条例规定，受到行政处罚的，相关行政执法机构应当将行政处罚中反映信用主体信用状况的信息依法纳入公共信用信息系统。
处罚条件及认定核对
-/
def check_529e4f948d9e_35 : Rule :=
  ⟨"公民、法人或者其他组织因违反本条例规定，受到行政处罚的", "相关行政执法机构应当将行政处罚中反映信用主体信用状况的信息依法纳入公共信用信息系统", .impose⟩
theorem rule_529e4f948d9e_35 (e : Evidence) :
    inspectCase check_529e4f948d9e_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_529e4f948d9e_35.situation = .yes ∧ e.responseScope check_529e4f948d9e_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_529e4f948d9e_35.branch e = .yes ∧
    e.record check_529e4f948d9e_35.branch check_529e4f948d9e_35.response = .yes :=
  documented_iff check_529e4f948d9e_35 e
example : tests check_529e4f948d9e_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
