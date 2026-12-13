import Std

/- 《黔南布依族苗族自治州涟江流域保护条例》
黔南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
-/

namespace LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州涟江流域保护条例»

/- 原文
第三条　本条例所称涟江流域是指自治州境内降雨汇入涟江干流及其支流的水域和陆域，包括地下水。
涟江干流是指自惠水县濛江街道办事处山河村与贵阳市花溪区青岩镇思潜村交界断面至罗甸县边阳镇交砚社区涟江汇入濛江断面之间的河段。
涟江主要支流是指流域内集水面积在二十平方公里以上的一级、二级支流。一级支流包括龙滩河、翁吟河、冷水河、鱼梁河、威远河、水源河、芦山河、长安河；二级支流包括猛簸河、长顺河、冗雷河及王佑河。
-/

/- 第三款主要支流的认定。流域内一级、二级支流的集水面积须达到二十平方公里。 -/
def majorTributary (inBasin : Bool) (order areaKm2 : Nat) : Bool :=
  inBasin && (order == 1 || order == 2) && decide (20 ≤ areaKm2)

theorem firstOrderAtThreshold (inBasin : Bool) :
    majorTributary inBasin 1 20 = inBasin := by
  cases inBasin <;> decide

example : majorTributary true 2 21 = true := by decide
example : majorTributary true 1 19 = false := by decide
example : majorTributary true 3 50 = false := by decide

/- 原文
第三十九条　违反本条例第三十二条第二款规定，蓄水工程管理单位未对库区范围内的垃圾进行清理的，由县级人民政府水行政主管部门责令限期改正，采取补救措施，处二千元以上一万元以下罚款。
-/

/- 蓄水工程管理单位未清理库区垃圾的罚款。适用该条的罚款金额须在二千元至一万元之间，含两端。 -/
def reservoirFineInRange (art39Applies : Bool) (amount : Nat) : Bool :=
  art39Applies && decide (2000 ≤ amount ∧ amount ≤ 10000)

theorem reservoirFineEndpoints :
    reservoirFineInRange true 2000 = true ∧
    reservoirFineInRange true 10000 = true := by decide

example : reservoirFineInRange true 5000 = true := by decide
example : reservoirFineInRange true 10001 = false := by decide
example : reservoirFineInRange false 5000 = false := by decide

end LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州涟江流域保护条例»


/- 《黔南布依族苗族自治州涟江流域保护条例》
黔南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
-/

namespace LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州涟江流域保护条例».Extra35

/- 原文
第三十五条　涟江流域内县级人民政府农业农村行政主管部门应当推广生物农药、生物防治等绿色防控技术，控制农药的过量使用，防止农业面源污染。
-/

/- 行政责任。涟江流域县级农业农村主管部门负责绿色防控推广、控制过量农药使用及预防面源污染。 -/
def lianjiangOversight35 (countyAgricultureAuthority lianjiangBasin greenPreventionPromotion pesticideOveruseControl diffusePollutionPrevention : Bool) : Bool := countyAgricultureAuthority && lianjiangBasin && greenPreventionPromotion && pesticideOveruseControl && diffusePollutionPrevention
theorem lianjiangOversight35Positive : lianjiangOversight35 true true true true true = true := rfl
example : lianjiangOversight35 true true true true true = true := rfl
example : lianjiangOversight35 true false true true true = false := rfl

end LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州涟江流域保护条例».Extra35
