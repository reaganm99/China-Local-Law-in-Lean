import Std

/- 《北海市养犬管理条例》
北海市人民代表大会常务委员会 · 索引公布日 2024-08-16，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市养犬管理条例»

/- 原文
第三条　养犬管理实行政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
-/

/- 养犬管理的四方参与原则。四类参与方式相结合 -/
def combinedGovernance (government keeper community publicOversight : Bool) : Bool :=
  government && keeper && community && publicOversight

theorem noCommunityNoCombinedGovernance (g k p : Bool) :
    combinedGovernance g k false p = false := by cases g <;> cases k <;> rfl

example : combinedGovernance true true true true = true := rfl
example : combinedGovernance true true false true = false := rfl

/- 原文
第六条　公安机关是养犬管理工作的主管部门，负责重点管理区内的养犬登记、犬只收容，建立养犬管理信息系统，对禁止养犬区和重点管理区狂犬、流浪犬进行控制和处置，依法查处养犬违法行为。
农业农村主管部门负责犬只狂犬病诊断、免疫、检疫、疫情监测，犬只经营市场、收容救助场所的防疫条件审查，犬只诊疗活动、犬只无害化处理的监督管理等工作。
卫生健康主管部门负责预防狂犬病的健康教育、狂犬病疫情预防监控等工作。
市场监督管理部门负责从事犬只经营活动的市场主体登记和监督管理工作。
城市管理综合执法部门负责查处因养犬影响市容环境卫生的行为，配合查处违法携犬出户、无证养犬等行为。
发展和改革、教育、财政、自然资源、住房和城乡建设、旅游文体、市政管理等有关部门在各自职责范围内做好养犬管理工作。
-/

/- 公安机关在重点管理区的登记和收容职责。同时落实区内养犬登记和犬只收容 -/
def keyAreaPoliceServices (register shelter : Bool) : Bool := register && shelter

theorem registrationAloneInsufficient : keyAreaPoliceServices true false = false := rfl

example : keyAreaPoliceServices true true = true := rfl
example : keyAreaPoliceServices false true = false := rfl

/- 原文
第九条　任何单位和个人对违法养犬行为有权进行劝阻，并可以通过政务服务便民热线或者直接向有关部门投诉和举报。有关部门应当及时处理，将处理情况告知投诉人或者举报人，并对投诉人或者举报人的信息予以保密。
-/

/- 违法养犬投诉举报渠道及有关部门后续义务。便民热线和直接反映任一即可，部门须及时处理、反馈和保密 -/
def dogComplaintChannel (hotline direct : Bool) : Bool := hotline || direct

def dogComplaintHandling (prompt notice confidential : Bool) : Bool :=
  prompt && notice && confidential

theorem hotlineWithoutConfidentialityInsufficient (direct : Bool) :
    dogComplaintChannel true direct = true ∧ dogComplaintHandling true true false = false :=
  ⟨rfl, rfl⟩

example : dogComplaintChannel false true && dogComplaintHandling true true true = true := rfl
example : dogComplaintChannel true false && dogComplaintHandling true false true = false := rfl

end LocalLaw.«广西壮族自治区».«北海市».«北海市养犬管理条例»


/- 《北海市养犬管理条例》
北海市人民代表大会常务委员会 · 索引公布日 2024-08-16，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市养犬管理条例».Extra27

/- 原文
第二十七条　犬只死亡的，养犬人及从事犬只收容、诊疗、经营等活动的单位和个人应当按照动物防疫相关规定，对犬只尸体进行无害化处理，不得随意丢弃。
-/

/- 限犬只死亡后的随意丢弃禁令。犬只死亡后，养犬人及从事犬只收容、诊疗、经营等活动的单位和个人不得随意丢弃犬只尸体。 -/
def violatesDiscardProhibition (dogDied keeper coveredActivity arbitraryDiscard : Bool) : Bool :=
  dogDied && (keeper || coveredActivity) && arbitraryDiscard

theorem coveredActivityTriggersDiscardProhibition (keeper : Bool) :
    violatesDiscardProhibition true keeper true true = true := by
  cases keeper <;> decide

example : violatesDiscardProhibition true true false true = true := by decide
example : violatesDiscardProhibition true false false true = false := by decide
example : violatesDiscardProhibition true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«北海市».«北海市养犬管理条例».Extra27
