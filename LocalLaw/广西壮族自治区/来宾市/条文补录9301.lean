import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第十条（节选）　公共停车场的建设用地按照下列规定的方式供应:（一）在工业、商业、旅游、娱乐等经营性用地内建设公共停车场的，应当与经营性用地一并通过招标、拍卖或者挂牌出让方式供地；（二）对新建独立占地、经营性的公共停车场用地，同一宗用地公告后只有一个意向用地者的，可以通过协议方式供地；（三）利用道路、广场、绿地等公共设施的地下空间资源建设停车场，可以按照地表出让建设用地使用权价格的一定比例确定出让底价；（四）法律、法规规定的其他供地方式。
按项核对办理规定
-/
def check_e272a4ac54cd_10 : Rule :=
  ⟨"公共停车场的建设用地按照下列规定的方式供应:", .standard, ["在工业、商业、旅游、娱乐等经营性用地内建设公共停车场的，应当与经营性用地一并通过招标、拍卖或者挂牌出让方式供地", "对新建独立占地、经营性的公共停车场用地，同一宗用地公告后只有一个意向用地者的，可以通过协议方式供地", "利用道路、广场、绿地等公共设施的地下空间资源建设停车场，可以按照地表出让建设用地使用权价格的一定比例确定出让底价", "法律、法规规定的其他供地方式"]⟩
theorem rule_e272a4ac54cd_10 (i : Nat) (e : Evidence) :
    review check_e272a4ac54cd_10 i e = positive check_e272a4ac54cd_10.mode ↔
    e.scope check_e272a4ac54cd_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e272a4ac54cd_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e272a4ac54cd_10 i e
example : tests check_e272a4ac54cd_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第十条（节选）　村（居）民委员会根据公共文化体育设施管理的需要做好下列工作：（一）协助有关部门、乡（镇）人民政府、街道办事处对管理区的公共文化体育设施进行管理；（二）负责村（社区）综合文化中心的日常运行管理；（三）负责管理区内未委托专门管理人的公共文化体育设施的日常运行管理；（四）引导群众利用公共文化体育设施开展日常文化体育活动。
按项核对列明工作
-/
def check_95eacf9f6f5d_10 : Rule :=
  ⟨"村（居）民委员会根据公共文化体育设施管理的需要做好下列工作：", .task, ["协助有关部门、乡（镇）人民政府、街道办事处对管理区的公共文化体育设施进行管理", "负责村（社区）综合文化中心的日常运行管理", "负责管理区内未委托专门管理人的公共文化体育设施的日常运行管理", "引导群众利用公共文化体育设施开展日常文化体育活动"]⟩
theorem rule_95eacf9f6f5d_10 (i : Nat) (e : Evidence) :
    review check_95eacf9f6f5d_10 i e = positive check_95eacf9f6f5d_10.mode ↔
    e.scope check_95eacf9f6f5d_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95eacf9f6f5d_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_95eacf9f6f5d_10 i e
example : tests check_95eacf9f6f5d_10 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第二十七条（节选）　莫土司衙署可以按照下列方式予以利用：（一）利用衙署建立博物馆、旅游景点，发展历史文化特色旅游；（二）利用馆藏文物举办展览，展示和宣传忻城土司历史文化；（三）利用衙署和馆藏文物开展学术研究和文化交流，开发文化产品；（四）其他有利于莫土司衙署合理利用的方式。
按项核对可选方式
-/
def check_d6eb366b492e_27 : Rule :=
  ⟨"莫土司衙署可以按照下列方式予以利用：", .option, ["利用衙署建立博物馆、旅游景点，发展历史文化特色旅游", "利用馆藏文物举办展览，展示和宣传忻城土司历史文化", "利用衙署和馆藏文物开展学术研究和文化交流，开发文化产品", "其他有利于莫土司衙署合理利用的方式"]⟩
theorem rule_d6eb366b492e_27 (i : Nat) (e : Evidence) :
    review check_d6eb366b492e_27 i e = positive check_d6eb366b492e_27.mode ↔
    e.scope check_d6eb366b492e_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d6eb366b492e_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d6eb366b492e_27 i e
example : tests check_d6eb366b492e_27 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
