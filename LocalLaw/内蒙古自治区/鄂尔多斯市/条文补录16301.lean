import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第十一条（节选）　住房和城乡建设部门应当履行下列消防安全职责：（一）按照法定的职权和程序对居民住宅区建设工程进行消防设计审查、消防验收、备案和抽查等工作；（二）对居民住宅区建设工程的建设、设计、施工、监理等单位执行消防法律、法规以及国家工程建设消防技术标准情况进行监督检查；
按引导语核对前两项义务
-/
def check_15495d608bd7_11 : Rule :=
  ⟨"住房和城乡建设部门应当履行下列消防安全职责", .must, "按照法定的职权和程序对居民住宅区建设工程进行消防设计审查、消防验收、备案和抽查等工作", "对居民住宅区建设工程的建设、设计、施工、监理等单位执行消防法律、法规以及国家工程建设消防技术标准情况进行监督检查"⟩
theorem rule_15495d608bd7_11 (e : Evidence) (i : Position) :
    review check_15495d608bd7_11 e i = .fulfilled ↔
    e.applies check_15495d608bd7_11 i (words check_15495d608bd7_11 i) = .yes ∧
    e.fact check_15495d608bd7_11 i (words check_15495d608bd7_11 i) = .yes :=
  positive_iff check_15495d608bd7_11 e i
example : tests check_15495d608bd7_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第十二条（节选）　苏木乡镇人民政府、街道办事处应当履行下列消防安全职责：（一）建立健全消防安全组织，明确负责消防安全工作的具体机构和人员，制定消防安全制度，落实消防安全措施；（二）加强消防基础设施建设，指导、支持和帮助嘎查、村（居）民委员会开展群众性的消防工作；
按引导语核对前两项义务
-/
def check_15495d608bd7_12 : Rule :=
  ⟨"苏木乡镇人民政府、街道办事处应当履行下列消防安全职责", .must, "建立健全消防安全组织，明确负责消防安全工作的具体机构和人员，制定消防安全制度，落实消防安全措施", "加强消防基础设施建设，指导、支持和帮助嘎查、村（居）民委员会开展群众性的消防工作"⟩
theorem rule_15495d608bd7_12 (e : Evidence) (i : Position) :
    review check_15495d608bd7_12 e i = .fulfilled ↔
    e.applies check_15495d608bd7_12 i (words check_15495d608bd7_12 i) = .yes ∧
    e.fact check_15495d608bd7_12 i (words check_15495d608bd7_12 i) = .yes :=
  positive_iff check_15495d608bd7_12 e i
example : tests check_15495d608bd7_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第四条（节选）　平安建设的主要任务是：（一）维护国家政治安全；（二）防范和化解重点领域风险；
按引导语核对前两项义务
-/
def check_3d709e33ad1e_4 : Rule :=
  ⟨"平安建设的主要任务是", .must, "维护国家政治安全", "防范和化解重点领域风险"⟩
theorem rule_3d709e33ad1e_4 (e : Evidence) (i : Position) :
    review check_3d709e33ad1e_4 e i = .fulfilled ↔
    e.applies check_3d709e33ad1e_4 i (words check_3d709e33ad1e_4 i) = .yes ∧
    e.fact check_3d709e33ad1e_4 i (words check_3d709e33ad1e_4 i) = .yes :=
  positive_iff check_3d709e33ad1e_4 e i
example : tests check_3d709e33ad1e_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第四十四条（节选）　旗区、部门和单位有下列情形之一的，市、旗区平安建设组织协调机构应当根据情节轻重，采取通报、约谈、挂牌督办等方式进行督导，并责令限期整改；情节严重的，按照有关规定予以处理：（一）未落实平安建设工作措施，基层基础工作薄弱，致使社会治安秩序混乱的；（二）在较短时间内连续发生重大刑事案件、群体性事件、公共安全事件的；
按引导语核对前两项的归属
-/
def check_3d709e33ad1e_44 : Rule :=
  ⟨"旗区、部门和单位有下列情形之一的，市、旗区平安建设组织协调机构应当根据情节轻重，采取通报、约谈、挂牌督办等方式进行督导，并责令限期整改；情节严重的，按照有关规定予以处理", .member, "未落实平安建设工作措施，基层基础工作薄弱，致使社会治安秩序混乱的", "在较短时间内连续发生重大刑事案件、群体性事件、公共安全事件的"⟩
theorem rule_3d709e33ad1e_44 (e : Evidence) (i : Position) :
    review check_3d709e33ad1e_44 e i = .listed ↔
    e.applies check_3d709e33ad1e_44 i (words check_3d709e33ad1e_44 i) = .yes ∧
    e.fact check_3d709e33ad1e_44 i (words check_3d709e33ad1e_44 i) = .yes :=
  positive_iff check_3d709e33ad1e_44 e i
example : tests check_3d709e33ad1e_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第二十五条（节选）　支持智能网联汽车以及功能型无人车在以下场景开展应用活动：（一）城市公交、出租车、汽车租赁等客运服务或者个人乘用车出行；（二）干线物流、点对点中短途货物运输、园区内货物接驳运输；
按引导语核对前两项的归属
-/
def check_f34818534d4b_25 : Rule :=
  ⟨"支持智能网联汽车以及功能型无人车在以下场景开展应用活动", .member, "城市公交、出租车、汽车租赁等客运服务或者个人乘用车出行", "干线物流、点对点中短途货物运输、园区内货物接驳运输"⟩
theorem rule_f34818534d4b_25 (e : Evidence) (i : Position) :
    review check_f34818534d4b_25 e i = .listed ↔
    e.applies check_f34818534d4b_25 i (words check_f34818534d4b_25 i) = .yes ∧
    e.fact check_f34818534d4b_25 i (words check_f34818534d4b_25 i) = .yes :=
  positive_iff check_f34818534d4b_25 e i
example : tests check_f34818534d4b_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第四十八条（节选）　智能网联汽车以及功能型无人车的应用主体有以下情形之一的，由工业和信息化主管部门责令暂停应用活动，并限期整改：（一）未按照规定将相关运行数据上传至智能网联汽车服务管理平台的；（二）未按照安全性自我声明载明的时间、路段、区域和项目开展相关活动的；
按引导语核对前两项的归属
-/
def check_f34818534d4b_48 : Rule :=
  ⟨"智能网联汽车以及功能型无人车的应用主体有以下情形之一的，由工业和信息化主管部门责令暂停应用活动，并限期整改", .member, "未按照规定将相关运行数据上传至智能网联汽车服务管理平台的", "未按照安全性自我声明载明的时间、路段、区域和项目开展相关活动的"⟩
theorem rule_f34818534d4b_48 (e : Evidence) (i : Position) :
    review check_f34818534d4b_48 e i = .listed ↔
    e.applies check_f34818534d4b_48 i (words check_f34818534d4b_48 i) = .yes ∧
    e.fact check_f34818534d4b_48 i (words check_f34818534d4b_48 i) = .yes :=
  positive_iff check_f34818534d4b_48 e i
example : tests check_f34818534d4b_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
