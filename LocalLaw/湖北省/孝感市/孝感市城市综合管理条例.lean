import Std

/- 《孝感市城市综合管理条例》
孝感市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-13
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
-/

namespace LocalLaw.«湖北省».«孝感市».«孝感市城市综合管理条例»

/- 原文
第三十三条　建设工程施工现场管理应当符合下列要求：
（一）施工现场应当规范设置硬质实体围挡，主要路段围挡高度不低于2.5米，一般路段围挡高度不低于1.8米；
（二）施工现场出入口及场内通行道路应当硬化，并设置车辆冲洗设施对驶出车辆进行冲洗保洁；
（三）拆除、爆破等工程作业，应当制定并实施防止扬尘污染的施工方案；
（四）砂石、灰浆、土方等易产生扬尘污染的物料，应当实行密闭化运输；
（五）裸露的场地和集中堆放的泥土、砂石、土方等，应当采取拦挡、覆盖、固化等防尘降尘措施。
-/

/- 施工现场围挡高度。主要路段最低二百五十厘米，一般路段最低一百八十厘米 -/
def minimumFenceHeightCm (mainRoad : Bool) : Nat :=
  if mainRoad then 250 else 180

def meetsFenceHeight (mainRoad : Bool) (heightCm : Nat) : Prop :=
  minimumFenceHeightCm mainRoad ≤ heightCm

theorem mainRoadHeightMeetsOrdinary {heightCm : Nat} (h : meetsFenceHeight true heightCm) :
    meetsFenceHeight false heightCm :=
  Nat.le_trans (show 180 ≤ 250 by decide) h

example : meetsFenceHeight true 250 := by unfold meetsFenceHeight minimumFenceHeightCm; decide
example : ¬ meetsFenceHeight true 249 := by unfold meetsFenceHeight minimumFenceHeightCm; decide

/- 原文
第四十九条　城市管理主管部门行使城市管理相对集中行政处罚权、实行城市管理综合执法的具体事项范围包括：
（一）住房城乡建设领域法律法规规章规定的行政处罚权；
（二）生态环境保护方面社会生活噪声污染、建筑施工噪声污染、建筑施工扬尘污染、餐饮服务业油烟污染、露天烧烤污染、城市焚烧沥青塑料垃圾等烟尘和恶臭污染、露天焚烧秸秆落叶等烟尘污染、燃放烟花爆竹污染等的行政处罚权；
（三）市场监督管理方面户外公共场所无照经营、违规设置户外广告的行政处罚权；
（四）水务管理方面向城市河道倾倒废弃物和垃圾及违规取土、城市河道违法建筑物拆除等的行政处罚权；
（五）食品药品监管方面户外公共场所食品销售和餐饮摊点无证经营，以及违法回收贩卖药品等的行政处罚权。
前款规定范围以外需要集中行使的具体行政处罚权，由市、县（市、区）人民政府按照有关规定和程序报省人民政府审批。
-/

/- 集中行使范围外处罚权。范围外确需集中行使的事项须报省政府审批 -/
def requiresProvincialApproval (withinListedScope needsCentralization : Bool) : Bool :=
  !withinListedScope && needsCentralization

theorem outsideScopeRequiresApproval : requiresProvincialApproval false true = true := by decide
example : requiresProvincialApproval true true = false := by decide
example : requiresProvincialApproval false false = false := by decide

end LocalLaw.«湖北省».«孝感市».«孝感市城市综合管理条例»
