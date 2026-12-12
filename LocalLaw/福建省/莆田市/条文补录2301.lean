import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第十三条（节选）　因公共利益需要征收中小学校、幼儿园的，应当先安置后征收，按照布局专项规划要求优先就地、就近安置，明确新校选址、建设规模、建设主体、建设周期、回迁时间，并妥善安置学生就近就学后进行征收，
并列行为核对
-/
def check_cd641ea89486_13 : Rule := ⟨"因公共利益需要征收中小学校、幼儿园的，", "先安置后征收，按照布局专项规划要求优先就地、就近安置，明确新校选址、建设规模、建设主体、建设周期、回迁时间", .none, "妥善安置学生就近就学后进行征收"⟩
theorem rule_cd641ea89486_13 (e : Evidence) :
    review check_cd641ea89486_13 e = .met ↔ fulfilled check_cd641ea89486_13 e :=
  met_iff check_cd641ea89486_13 e
example : tests check_cd641ea89486_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第十九条（节选）　提出法规案，应当同时提交法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_2653133ec44d_19 : Rule := ⟨"提出法规案，", "同时提交法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_2653133ec44d_19 (e : Evidence) :
    review check_2653133ec44d_19 e = .met ↔ fulfilled check_2653133ec44d_19 e :=
  met_iff check_2653133ec44d_19 e
example : tests check_2653133ec44d_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第十九条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采取密闭、覆盖等防护措施，防止物料遗撒，并按照规定路线行驶。
并列行为核对
-/
def check_eed03bb2e2ef_19 : Rule := ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，", "采取密闭、覆盖等防护措施，防止物料遗撒", .none, "按照规定路线行驶"⟩
theorem rule_eed03bb2e2ef_19 (e : Evidence) :
    review check_eed03bb2e2ef_19 e = .met ↔ fulfilled check_eed03bb2e2ef_19 e :=
  met_iff check_eed03bb2e2ef_19 e
example : tests check_eed03bb2e2ef_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第二十二条（节选）　修剪树木应当兼顾设施安全和树木正常生长需要，并严格按照有关技术规范进行。
并列行为核对
-/
def check_11ff289ebeb2_22 : Rule := ⟨"修剪树木", "兼顾设施安全和树木正常生长需要", .none, "严格按照有关技术规范进行"⟩
theorem rule_11ff289ebeb2_22 (e : Evidence) :
    review check_11ff289ebeb2_22 e = .met ↔ fulfilled check_11ff289ebeb2_22 e :=
  met_iff check_11ff289ebeb2_22 e
example : tests check_11ff289ebeb2_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第二十四条（节选）　县（区）林业、园林绿化主管部门应当履行本行政区域古树名木保护管理职责，并在古树名木认定后一个月内依照有关规定确定本行政区域古树名木管护责任单位（人），
并列行为核对
-/
def check_11ff289ebeb2_24 : Rule := ⟨"县（区）林业、园林绿化主管部门", "履行本行政区域古树名木保护管理职责", .none, "在古树名木认定后一个月内依照有关规定确定本行政区域古树名木管护责任单位（人）"⟩
theorem rule_11ff289ebeb2_24 (e : Evidence) :
    review check_11ff289ebeb2_24 e = .met ↔ fulfilled check_11ff289ebeb2_24 e :=
  met_iff check_11ff289ebeb2_24 e
example : tests check_11ff289ebeb2_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第二十六条（节选）　市、县（区）人民政府应当对本行政区域内流域水体进行排查，发现黑臭水体并向社会公布，
并列公开核对
-/
def check_e0ba4add2a02_26 : Rule := ⟨"市、县（区）人民政府", "对本行政区域内流域水体进行排查，发现黑臭水体", .audience "向社会", "公布"⟩
theorem rule_e0ba4add2a02_26 (e : Evidence) :
    review check_e0ba4add2a02_26 e = .met ↔ fulfilled check_e0ba4add2a02_26 e :=
  met_iff check_e0ba4add2a02_26 e
example : tests check_e0ba4add2a02_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
