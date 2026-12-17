import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《唐山市人民代表大会常务委员会关于修改部分地方性法规的决定》 · 原文第 128 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c86aa3820
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161287c86aa3820

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161287c86aa3820

/- 《唐山市人民代表大会常务委员会关于修改部分法规的决定》 · 原文第 44 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c90503824
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161287c90503824

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161287c90503824

/- 《唐山市人民代表大会常务委员会关于废止地方性法规中若干行政许可规定的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f64e53fba49e6
废止《唐山市农药经营管理办法》第十条和第十一条设定的"农药经营许可"；

农药经营许可废止涉及的条号。所列输入至少一项成立。
-/
namespace LocalLaw.Excerpts.Vff8080816f3cbb3c016f64e53fba49e6

def checkRule
    («第十条» : Bool)
    («第十一条» : Bool) : Bool :=
  «第十条» || «第十一条»

theorem checks :
    checkRule false false = false ∧
    checkRule true false = true ∧
    checkRule false true = true := by decide

end LocalLaw.Excerpts.Vff8080816f3cbb3c016f64e53fba49e6

/- 《唐山市人民代表大会常务委员会关于第二批废止地方性法规中若干行政许可规定的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f64c4cd034974
废止《唐山市市政工程设施管理条例》第十五条规定的"占用、挖掘城市道路由公安交通管理部门办理审批"的行政许可规定；

废止的审批规定。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8080816f3cbb3c016f64c4cd034974

def checkRule
    («占用或挖掘城市道路» : Bool)
    («由公安交通管理部门办理审批» : Bool) : Bool :=
  «占用或挖掘城市道路» && «由公安交通管理部门办理审批»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816f3cbb3c016f64c4cd034974
