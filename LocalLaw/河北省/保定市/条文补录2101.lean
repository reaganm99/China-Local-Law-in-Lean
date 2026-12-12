import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第二十三条（节选）　市、县级、乡（镇）人民政府和街道办事处可以通过设立保护管理组织、购买服务等方式，对保护对象实施日常保护和管理。
许可条件与方式
-/
def check_58cdca8ade8f_23 : Rule := ⟨.may, none, some "市、县级、乡（镇）人民政府和街道办事处", .method "通过设立保护管理组织、购买服务等方式", "对保护对象实施日常保护和管理"⟩
theorem rule_58cdca8ade8f_23 (e : Evidence) :
    review check_58cdca8ade8f_23 e = .allowed ↔ established check_58cdca8ade8f_23 e :=
  established_iff check_58cdca8ade8f_23 e
example : tests check_58cdca8ade8f_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第八条（节选）　市容和环境卫生行政主管部门可以招募城市市容和环境卫生监督员，协助做好宣传教育和纠正违法行为的工作。
许可条件与完整事项
-/
def check_85481e54e05b_8 : Rule := ⟨.may, none, some "市容和环境卫生行政主管部门", .none, "招募城市市容和环境卫生监督员，协助做好宣传教育和纠正违法行为的工作"⟩
theorem rule_85481e54e05b_8 (e : Evidence) :
    review check_85481e54e05b_8 e = .allowed ↔ established check_85481e54e05b_8 e :=
  established_iff check_85481e54e05b_8 e
example : tests check_85481e54e05b_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文节选
第八条（节选）　市和相关县级人民政府可以对定窑文化资源相对集中、特色鲜明、保存完整的历史文化街区、名镇名村和传统村落、特色产业集聚区等特定区域，实行区域性整体保护，制定专项保护规划，在资金投入、基础设施建设等方面给予支持和保障。
许可条件与完整事项
-/
def check_269d24d62c1c_8 : Rule := ⟨.may, none, some "市和相关县级人民政府", .none, "对定窑文化资源相对集中、特色鲜明、保存完整的历史文化街区、名镇名村和传统村落、特色产业集聚区等特定区域，实行区域性整体保护，制定专项保护规划，在资金投入、基础设施建设等方面给予支持和保障"⟩
theorem rule_269d24d62c1c_8 (e : Evidence) :
    review check_269d24d62c1c_8 e = .allowed ↔ established check_269d24d62c1c_8 e :=
  established_iff check_269d24d62c1c_8 e
example : tests check_269d24d62c1c_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文节选
第二十三条（节选）　市和相关县级人民政府可以通过财政注资、鼓励捐赠等方式设立专项基金，专门用于定窑文化保护传承利用工作，发挥财政资金带动社会投资、支持创新创业、促进中小企业成长等作用。
许可条件与完整事项
-/
def check_269d24d62c1c_23 : Rule := ⟨.may, none, some "市和相关县级人民政府", .none, "通过财政注资、鼓励捐赠等方式设立专项基金，专门用于定窑文化保护传承利用工作，发挥财政资金带动社会投资、支持创新创业、促进中小企业成长等作用"⟩
theorem rule_269d24d62c1c_23 (e : Evidence) :
    review check_269d24d62c1c_23 e = .allowed ↔ established check_269d24d62c1c_23 e :=
  established_iff check_269d24d62c1c_23 e
example : tests check_269d24d62c1c_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第三十三条（节选）　工业遗产保护责任人可以采取建设创意产业园、主题博物馆、主题文化广场、遗址公园等多种方式，展示和利用工业遗产。
许可条件与方式
-/
def check_0f896e9abd33_33 : Rule := ⟨.may, none, some "工业遗产保护责任人", .method "采取建设创意产业园、主题博物馆、主题文化广场、遗址公园等多种方式", "展示和利用工业遗产"⟩
theorem rule_0f896e9abd33_33 (e : Evidence) :
    review check_0f896e9abd33_33 e = .allowed ↔ established check_0f896e9abd33_33 e :=
  established_iff check_0f896e9abd33_33 e
example : tests check_0f896e9abd33_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第九条（节选）　公民、法人和其他组织可以通过捐赠等方式设立清西陵文物保护基金，专门用于清西陵文物保护。
许可条件与完整事项
-/
def check_4166e0b9b397_9 : Rule := ⟨.may, none, some "公民、法人和其他组织", .none, "通过捐赠等方式设立清西陵文物保护基金，专门用于清西陵文物保护"⟩
theorem rule_4166e0b9b397_9 (e : Evidence) :
    review check_4166e0b9b397_9 e = .allowed ↔ established check_4166e0b9b397_9 e :=
  established_iff check_4166e0b9b397_9 e
example : tests check_4166e0b9b397_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第十九条（节选）　市、县级人民政府可以通过依法利用存量建设用地等方式，支持职业学校和企业开展职业教育产教融合。
许可条件与方式
-/
def check_47a37fefe171_19 : Rule := ⟨.may, none, some "市、县级人民政府", .method "通过依法利用存量建设用地等方式", "支持职业学校和企业开展职业教育产教融合"⟩
theorem rule_47a37fefe171_19 (e : Evidence) :
    review check_47a37fefe171_19 e = .allowed ↔ established check_47a37fefe171_19 e :=
  established_iff check_47a37fefe171_19 e
example : tests check_47a37fefe171_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
