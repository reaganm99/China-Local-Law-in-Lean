import Std

/- 《邢台市社会信用促进条例》
邢台市人民代表大会常务委员会 · 索引公布日 2022-06-08，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市社会信用促进条例»

/- 原文
第三十四条　信用主体有权知晓其信用信息采集、使用等情况，以及其信用报告载明的信息来源和变动理由。
市、县级社会信用主管部门、公共信用信息提供单位，应当依法通过信用门户网站、移动终端、自助服务终端、服务窗口等提供信息查询服务。
未经信用主体书面授权，任何单位和个人不得查询其非公开的信用信息，法律、法规另有规定的除外。
-/

/- 非公开信用信息查询。查询非公开信用信息须经信用主体书面授权，法律、法规另有规定的除外 -/
def creditQueryBarred (nonpublic writtenAuthorization statutoryException : Bool) : Bool :=
  nonpublic && !(writtenAuthorization || statutoryException)

theorem nonpublicQueryBarredWithoutAuthorizationOrException
    (writtenAuthorization statutoryException : Bool) :
    creditQueryBarred true writtenAuthorization statutoryException = true ↔
      writtenAuthorization = false ∧ statutoryException = false := by
  cases writtenAuthorization <;> cases statutoryException <;>
    unfold creditQueryBarred <;> decide

example : creditQueryBarred true false false = true := by decide
example : creditQueryBarred true true false = false := by decide
example : creditQueryBarred true false true = false := by decide

/- 原文
第三十五条　信用主体失信信息披露期限依照国家、省和市的有关规定执行。失信信息披露期限届满的，市、县级社会信用主管部门应当将该信息从信用门户网站、查询界面删除，转档保存，不得对外公示或者提供查询。
-/

/- 失信信息披露期限届满后的处理。披露期限届满后，市、县级社会信用主管部门应从信用门户网站和查询界面删除信息，转档保存，并停止对外公示和提供查询 -/
def expiredCreditDisclosureHandled (expired portalRemoved queryInterfaceRemoved
    archived publicDisplay externalQuery : Bool) : Bool :=
  !expired ||
    (portalRemoved && queryInterfaceRemoved && archived && !publicDisplay && !externalQuery)

theorem expiredDisclosureCannotRemainQueryable
    (portalRemoved queryInterfaceRemoved archived publicDisplay : Bool) :
    expiredCreditDisclosureHandled true portalRemoved queryInterfaceRemoved
      archived publicDisplay true = false := by
  cases portalRemoved <;> cases queryInterfaceRemoved <;>
    cases archived <;> cases publicDisplay <;> decide

example : expiredCreditDisclosureHandled true true true true false false = true := by decide
example : expiredCreditDisclosureHandled true true false true false false = false := by decide
example : expiredCreditDisclosureHandled true true true true false true = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市社会信用促进条例»
