import Std

/- 《吕梁市控制和查处违法建设条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2023-04-05，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市控制和查处违法建设条例»

/- 原文
第三条　本条例所称违法建设，是指违反城乡规划或者国土空间规划及其相关法律、法规的下列情形：
（一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；
（二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；
（三）未经批准进行临时建设、未按照批准内容进行临时建设或者临时建设工程超过批准的使用期限未拆除的；
（四）其他违反城乡规划或者国土空间规划及其相关法律、法规规定的。
《中华人民共和国城乡规划法》施行前已建成的建设工程，是否属于违法建设，依照建设时施行的法律、法规和城乡规划予以认定，但根据现行城乡规划或者国土空间规划和法律、法规不认定为违法建设的除外。
违反城乡规划的事实持续存在的，属于违法建设的继续状态。
-/

/- 第三项。未经批准、违反批准内容或者超过批准使用期限仍未拆除的临时建设属于列举情形 -/
def temporaryViolation (approved complies overdue removed : Bool) : Bool :=
  !approved || !complies || (overdue && !removed)

theorem overdueTemporaryWork : temporaryViolation true true true false = true := by decide

example : temporaryViolation false true false false = true := by decide
example : temporaryViolation true true true true = false := by decide

/- 原文
第十二条　市、县（市、区）人民政府相关部门应当依法履行下列控制和查处违法建设联动职责：
（一）不动产登记部门不得为违法建设工程办理不动产登记；
（二）行政审批主管部门对应当取得而未取得建设工程规划许可证或者乡村建设规划许可证的建设工程，不得核发施工许可证，对认定的违法建设工程，不得办理预售许可证、竣工验收备案；
（三）住房和城乡建设主管部门在监督检查中发现违法建设的，责令停止施工，及时移送有权机关；
（四）公安机关依照法定职责协助查处违法建设，及时处置以暴力、威胁或者其他方法阻碍执行公务的违法行为；
（五）其他相关部门按照各自职责和指导协调机构的要求，做好控制和查处违法建设工作。
-/

/- 第二项施工许可。工程依法应当取得适用的规划许可证而未取得时，行政审批主管部门不得核发施工许可证 -/
def constructionPermitProhibited (planningPermitRequired planningPermitHeld : Bool) : Bool :=
  planningPermitRequired && !planningPermitHeld

theorem constructionPermitBar :
    constructionPermitProhibited true false = true := by decide

example : constructionPermitProhibited true true = false := by decide
example : constructionPermitProhibited false false = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市控制和查处违法建设条例»
