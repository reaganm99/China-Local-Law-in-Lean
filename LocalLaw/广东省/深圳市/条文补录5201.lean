import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第三十条（节选）　对不称职、失职、渎职的人员，依照有关法律、法规的规定处理。
两类引用要求核对
-/
def check_35651e14deb9_30 : Rule :=
  ⟨"对不称职、失职、渎职的人员，", "依照有关法律、法规的规定", .laws, (some .regulations), "处理"⟩
theorem rule_35651e14deb9_30 (e : Evidence) :
    review check_35651e14deb9_30 e = .conforms ↔ aligned check_35651e14deb9_30 e :=
  aligned_iff check_35651e14deb9_30 e
example : tests check_35651e14deb9_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第七十条（节选）　渔港以及渔港海域的交通安全，由市、区海洋渔业部门依照法律、法规的有关规定负责管理。
两类引用要求核对
-/
def check_160e86615b3c_70 : Rule :=
  ⟨"渔港以及渔港海域的交通安全，由市、区海洋渔业部门", "依照法律、法规的有关规定", .laws, (some .regulations), "负责管理"⟩
theorem rule_160e86615b3c_70 (e : Evidence) :
    review check_160e86615b3c_70 e = .conforms ↔ aligned check_160e86615b3c_70 e :=
  aligned_iff check_160e86615b3c_70 e
example : tests check_160e86615b3c_70 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第十条（节选）　价格鉴证人必须依照国家有关规定取得价格鉴证执业资格，并依法注册，方可在价格鉴证机构从事价格鉴证工作。
单类引用要求核对
-/
def check_ea2de79a9e9e_10 : Rule :=
  ⟨"价格鉴证人必须", "依照国家有关规定", .national, none, "取得价格鉴证执业资格，并依法注册，方可在价格鉴证机构从事价格鉴证工作"⟩
theorem rule_ea2de79a9e9e_10 (e : Evidence) :
    review check_ea2de79a9e9e_10 e = .conforms ↔ aligned check_ea2de79a9e9e_10 e :=
  aligned_iff check_ea2de79a9e9e_10 e
example : tests check_ea2de79a9e9e_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第二十一条（节选）　基本水价的制定和调整应当按照有关法律、法规的规定，经公开听证后，报市人民政府批准公布执行。
两类引用要求核对
-/
def check_cbe905faf8ac_21 : Rule :=
  ⟨"基本水价的制定和调整应当", "按照有关法律、法规的规定", .laws, (some .regulations), "经公开听证后，报市人民政府批准公布执行"⟩
theorem rule_cbe905faf8ac_21 (e : Evidence) :
    review check_cbe905faf8ac_21 e = .conforms ↔ aligned check_cbe905faf8ac_21 e :=
  aligned_iff check_cbe905faf8ac_21 e
example : tests check_cbe905faf8ac_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第二十七条（节选）　对经过加工并达到国家标准、行业标准的粉煤灰等废渣，按照国家有关规定收取费用。
单类引用要求核对
-/
def check_b8df6aa54308_27 : Rule :=
  ⟨"对经过加工并达到国家标准、行业标准的粉煤灰等废渣，", "按照国家有关规定", .national, none, "收取费用"⟩
theorem rule_b8df6aa54308_27 (e : Evidence) :
    review check_b8df6aa54308_27 e = .conforms ↔ aligned check_b8df6aa54308_27 e :=
  aligned_iff check_b8df6aa54308_27 e
example : tests check_b8df6aa54308_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第二十九条（节选）　在农产品质量安全监督抽检中，经检测不合格的，由市场监管部门依照有关法律法规规定处罚。
两类引用要求核对
-/
def check_cff8faa8eba1_29 : Rule :=
  ⟨"在农产品质量安全监督抽检中，经检测不合格的，由市场监管部门", "依照有关法律法规规定", .laws, (some .regulations), "处罚"⟩
theorem rule_cff8faa8eba1_29 (e : Evidence) :
    review check_cff8faa8eba1_29 e = .conforms ↔ aligned check_cff8faa8eba1_29 e :=
  aligned_iff check_cff8faa8eba1_29 e
example : tests check_cff8faa8eba1_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
