import Std

/- 《江苏省产业技术研究院发展促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
-/

namespace LocalLaw.«江苏省».«本级».«江苏省产业技术研究院发展促进条例»

/- 原文
第十六条　支持省产研院、省产研院公司与项目经理及其科研团队建立优势互补、分工明确、风险共担、利益共享的产业技术创新项目实施机制，推动引领产业升级、填补国内空白、解决产业重大技术难题的项目开发、应用和产业化。
省产研院可以对产业技术创新项目给予资金支持，约定产业技术创新项目实施阶段目标以及项目终止、资金收回等事项；产业技术创新项目公司依法进行股权融资的，由省产研院公司按照约定获得相应权益。
-/

/- 项目股权融资权益。产业技术创新项目公司依法开展股权融资时，由省产研院公司按照约定取得相应权益。 -/
def getsAgreedEquity (lawfulEquityFinancing agreedEntitlement : Bool) : Bool :=
  lawfulEquityFinancing && agreedEntitlement

theorem agreed_equity_requires_lawful_financing (financing agreement : Bool) :
    getsAgreedEquity financing agreement = true ↔ financing = true ∧ agreement = true := by
  cases financing <;> cases agreement <;> decide

example : getsAgreedEquity true true = true := by decide
example : getsAgreedEquity true false = false := by decide

/- 原文
第三十条　省产研院应当建立健全内部审计、合规性审查、廉洁从业等管理制度，强化内部监督，加强内部控制；实行信息披露和年度报告制度，除依法应当保密的外，重大事项和年度报告及时向社会公开，并接受有关部门和社会的监督。
-/

/- 依法保密的公开例外。除依法应当保密外，重大事项和年度报告及时向社会公开。 -/
def requiresPublicDisclosure (majorMatter annualReport legallyConfidential : Bool) : Bool :=
  (majorMatter || annualReport) && !legallyConfidential

theorem confidentiality_excludes_disclosure (major report : Bool) :
    requiresPublicDisclosure major report true = false := by
  cases major <;> cases report <;> decide

example : requiresPublicDisclosure false true false = true := by decide
example : requiresPublicDisclosure true false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省产业技术研究院发展促进条例»
