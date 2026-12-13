import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第二十条（节选）　在传统村落保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护发展规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_da5f5b2408cd_20 : Rule :=
  ⟨"在传统村落保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护发展规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_da5f5b2408cd_20 (e : Evidence) (i : Position) :
    review check_da5f5b2408cd_20 e i = .prohibited ↔
    e.applies check_da5f5b2408cd_20 i (words check_da5f5b2408cd_20 i) = .yes ∧
    e.fact check_da5f5b2408cd_20 i (words check_da5f5b2408cd_20 i) = .yes :=
  positive_iff check_da5f5b2408cd_20 e i
example : tests check_da5f5b2408cd_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第三十六条（节选）　市、县（市、区）人民政府和有关部门应当加强下列设施设备的建设与管理：（一）社会主义核心价值观主题景观等公益广告宣传设施；（二）城市道路、人行天桥、地下通道、道路照明、环境卫生、雨污分流和污水排放系统等市政设施；
按引导语核对前两项的归属
-/
def check_f2c5ccbe066d_36 : Rule :=
  ⟨"市、县（市、区）人民政府和有关部门应当加强下列设施设备的建设与管理", .member, "社会主义核心价值观主题景观等公益广告宣传设施", "城市道路、人行天桥、地下通道、道路照明、环境卫生、雨污分流和污水排放系统等市政设施"⟩
theorem rule_f2c5ccbe066d_36 (e : Evidence) (i : Position) :
    review check_f2c5ccbe066d_36 e i = .listed ↔
    e.applies check_f2c5ccbe066d_36 i (words check_f2c5ccbe066d_36 i) = .yes ∧
    e.fact check_f2c5ccbe066d_36 i (words check_f2c5ccbe066d_36 i) = .yes :=
  positive_iff check_f2c5ccbe066d_36 e i
example : tests check_f2c5ccbe066d_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《韶关市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
原文节选
第二十三条（节选）　并按照下列规定处以罚款：（一）没有违法所得或者违法所得一万元以下的，处二万元的罚款;（二）违法所得一万元以上五万元以下的，处违法所得的两倍罚款，最高处以十万元罚款。
按引导语核对前两项的归属
-/
def check_394524b89665_23 : Rule :=
  ⟨"并按照下列规定处以罚款", .member, "没有违法所得或者违法所得一万元以下的，处二万元的罚款", "违法所得一万元以上五万元以下的，处违法所得的两倍罚款，最高处以十万元罚款"⟩
theorem rule_394524b89665_23 (e : Evidence) (i : Position) :
    review check_394524b89665_23 e i = .listed ↔
    e.applies check_394524b89665_23 i (words check_394524b89665_23 i) = .yes ∧
    e.fact check_394524b89665_23 i (words check_394524b89665_23 i) = .yes :=
  positive_iff check_394524b89665_23 e i
example : tests check_394524b89665_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《韶关市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
原文节选
第二十七条（节选）　违反第二十条规定的，由公安部门责令停止燃放，按照下列规定处以罚款：（一）燃放Ⅴ级大型焰火燃放活动的处以一万元罚款;（二）燃放Ⅳ、Ⅲ、Ⅱ、Ⅰ级大型焰火燃放活动的，从二万元起依级增加一万元罚款，最高处以五万元罚款。
按引导语核对前两项的归属
-/
def check_394524b89665_27 : Rule :=
  ⟨"违反第二十条规定的，由公安部门责令停止燃放，按照下列规定处以罚款", .member, "燃放Ⅴ级大型焰火燃放活动的处以一万元罚款", "燃放Ⅳ、Ⅲ、Ⅱ、Ⅰ级大型焰火燃放活动的，从二万元起依级增加一万元罚款，最高处以五万元罚款"⟩
theorem rule_394524b89665_27 (e : Evidence) (i : Position) :
    review check_394524b89665_27 e i = .listed ↔
    e.applies check_394524b89665_27 i (words check_394524b89665_27 i) = .yes ∧
    e.fact check_394524b89665_27 i (words check_394524b89665_27 i) = .yes :=
  positive_iff check_394524b89665_27 e i
example : tests check_394524b89665_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
