import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第十九条（节选）　因生源不足、办学条件不符合规定标准等原因，确需撤销或者合并学校的，由区县（自治县）教育行政部门提出方案，报同级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_309203bf7c3a_19 : Rule := ⟨"因生源不足、办学条件不符合规定标准等原因，确需撤销或者合并学校的，由区县（自治县）教育行政部门提出方案，", "报", "同级人民政府", .approval, .organize, none⟩
theorem rule_309203bf7c3a_19 (e : Evidence) : review check_309203bf7c3a_19 e = .met ↔ inOrder check_309203bf7c3a_19 e :=
  ordered_iff check_309203bf7c3a_19 e
example : tests check_309203bf7c3a_19 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第八条（节选）　认定办法由市科学技术行政主管部门拟定，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_a891e7501187_8 : Rule := ⟨"认定办法由市科学技术行政主管部门拟定，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_a891e7501187_8 (e : Evidence) : review check_a891e7501187_8 e = .met ↔ inOrder check_a891e7501187_8 e :=
  ordered_iff check_a891e7501187_8 e
example : tests check_a891e7501187_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第九条（节选）　高速公路养护计划由高速公路经营企业编制并报市公路管理机构同意后组织实施。
报批后单项程序核对
-/
def check_bd6e978d743a_9 : Rule := ⟨"高速公路养护计划由高速公路经营企业编制并", "报", "市公路管理机构", .consent, .organize, none⟩
theorem rule_bd6e978d743a_9 (e : Evidence) : review check_bd6e978d743a_9 e = .met ↔ inOrder check_bd6e978d743a_9 e :=
  ordered_iff check_bd6e978d743a_9 e
example : tests check_bd6e978d743a_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第四十五条（节选）　市、区县（自治县）交通运输主管部门应当依法编制地震、泥石流、雨雪冰冻灾害以及其他影响、破坏公路的突发事件应急预案，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_bd6e978d743a_45 : Rule := ⟨"市、区县（自治县）交通运输主管部门应当依法编制地震、泥石流、雨雪冰冻灾害以及其他影响、破坏公路的突发事件应急预案，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_bd6e978d743a_45 (e : Evidence) : review check_bd6e978d743a_45 e = .met ↔ inOrder check_bd6e978d743a_45 e :=
  ordered_iff check_bd6e978d743a_45 e
example : tests check_bd6e978d743a_45 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第二十三条（节选）　国家教育考试需要启用副题考试的，由市教育考试机构报经国家教育考试管理部门批准后实施。
报批后单项程序核对
-/
def check_dcc49163d979_23 : Rule := ⟨"国家教育考试需要启用副题考试的，由市教育考试机构", "报经", "国家教育考试管理部门", .approval, .implement, none⟩
theorem rule_dcc49163d979_23 (e : Evidence) : review check_dcc49163d979_23 e = .met ↔ inOrder check_dcc49163d979_23 e :=
  ordered_iff check_dcc49163d979_23 e
example : tests check_dcc49163d979_23 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第九条（节选）　最低生活保障标准由市民政部门会同财政、统计、物价等市级相关行政部门制定，报市人民政府批准后，向社会公布。
报批后单项程序核对
-/
def check_5d91112b9b8a_9 : Rule := ⟨"最低生活保障标准由市民政部门会同财政、统计、物价等市级相关行政部门制定，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_5d91112b9b8a_9 (e : Evidence) : review check_5d91112b9b8a_9 e = .met ↔ inOrder check_5d91112b9b8a_9 e :=
  ordered_iff check_5d91112b9b8a_9 e
example : tests check_5d91112b9b8a_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第九条（节选）　市、区县（自治县）天然气管理部门应当会同本级有关部门，依据国民经济和社会发展规划、土地利用总体规划、城乡规划、能源规划等，以及上一级天然气发展规划，组织编制本行政区域的天然气发展规划，报本级人民政府批准后组织实施，
报批后单项程序核对
-/
def check_bb459f0b56b4_9 : Rule := ⟨"市、区县（自治县）天然气管理部门应当会同本级有关部门，依据国民经济和社会发展规划、土地利用总体规划、城乡规划、能源规划等，以及上一级天然气发展规划，组织编制本行政区域的天然气发展规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_bb459f0b56b4_9 (e : Evidence) : review check_bb459f0b56b4_9 e = .met ↔ inOrder check_bb459f0b56b4_9 e :=
  ordered_iff check_bb459f0b56b4_9 e
example : tests check_bb459f0b56b4_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第二十五条（节选）　渔业资源增殖保护费征收使用办法由市人民政府渔业行政主管部门依据国家规定会同财政、发展改革部门制定，报市人民政府批准后施行。
报批后单项程序核对
-/
def check_d8770e9b5b00_25 : Rule := ⟨"渔业资源增殖保护费征收使用办法由市人民政府渔业行政主管部门依据国家规定会同财政、发展改革部门制定，", "报", "市人民政府", .approval, .commence, none⟩
theorem rule_d8770e9b5b00_25 (e : Evidence) : review check_d8770e9b5b00_25 e = .met ↔ inOrder check_d8770e9b5b00_25 e :=
  ordered_iff check_d8770e9b5b00_25 e
example : tests check_d8770e9b5b00_25 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第五条（节选）　市规划自然资源主管部门会同市发展改革等部门，根据国家基础测绘规划、市国民经济和社会发展规划，组织编制包含基础测绘规划内容的全市测绘地理信息发展规划，报市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_df27ece25c7e_5 : Rule := ⟨"市规划自然资源主管部门会同市发展改革等部门，根据国家基础测绘规划、市国民经济和社会发展规划，组织编制包含基础测绘规划内容的全市测绘地理信息发展规划，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_df27ece25c7e_5 (e : Evidence) : review check_df27ece25c7e_5 e = .met ↔ inOrder check_df27ece25c7e_5 e :=
  ordered_iff check_df27ece25c7e_5 e
example : tests check_df27ece25c7e_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第四十一条（节选）　乡镇（街道）行政区域界线的标准画法图由市民政部门和市规划自然资源主管部门依据行政区域界线勘定成果共同拟定，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_df27ece25c7e_41 : Rule := ⟨"乡镇（街道）行政区域界线的标准画法图由市民政部门和市规划自然资源主管部门依据行政区域界线勘定成果共同拟定，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_df27ece25c7e_41 (e : Evidence) : review check_df27ece25c7e_41 e = .met ↔ inOrder check_df27ece25c7e_41 e :=
  ordered_iff check_df27ece25c7e_41 e
example : tests check_df27ece25c7e_41 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
