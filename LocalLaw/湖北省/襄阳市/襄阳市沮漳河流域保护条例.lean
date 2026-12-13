import Std

/- 《襄阳市沮漳河流域保护条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳市沮漳河流域保护条例»

/- 原文
第二十六条　县级以上人民政府农业农村主管部门应当推行农药、化肥等农业投入品减量化使用和农业废弃物资源化利用，开展测土配方施肥，推广有机肥、高效低毒低残留农药的使用，推广生物防治、物理防治等绿色防控技术；开展废旧农用薄膜、农药包装废弃物等的回收和无害化处理，防治农业面源污染。
-/

/- 县级以上农业农村主管部门的废旧农用薄膜处置职责。本条列举的两项处置工作为回收和无害化处理 -/
def filmHandlingCompliant (countyOrAbove agricultureAuthority recovered treatedHarmlessly : Bool) : Bool :=
  !(countyOrAbove && agricultureAuthority) || (recovered && treatedHarmlessly)

theorem recoveryAloneInsufficient :
    filmHandlingCompliant true true true false = false := by decide

example : filmHandlingCompliant true true true true = true := by decide
example : filmHandlingCompliant true true false true = false := by decide

/- 原文
第四十一条　人民检察院或者法律规定的社会组织对污染沮漳河流域水环境、破坏沮漳河流域水生态等损害社会公共利益的行为，依法提起环境公益诉讼。
-/

/- 沮漳河流域环境公益诉讼的主体与行为范围。人民检察院或者法律规定的社会组织对流域内损害社会公共利益的相关行为依法起诉 -/
inductive EnvironmentalPlaintiff where
  | procuratorate
  | statutorySocialOrganization
  | other

def listedLawsuitConditions (plaintiff : EnvironmentalPlaintiff)
    (basinEnvironmentalHarm publicInterestHarm : Bool) : Bool :=
  let listedPlaintiff := match plaintiff with
    | .procuratorate | .statutorySocialOrganization => true
    | .other => false
  listedPlaintiff && basinEnvironmentalHarm && publicInterestHarm

theorem publicInterestHarmRequired (plaintiff : EnvironmentalPlaintiff) (inBasin : Bool) :
    listedLawsuitConditions plaintiff inBasin false = false := by
  simp [listedLawsuitConditions]

example : listedLawsuitConditions .statutorySocialOrganization true true = true := by decide
example : listedLawsuitConditions .other true true = false := by decide

/- 原文
第五十四条　本条例自2025年1月1日施行。
-/

/- 施行日。以条文载明的2025年1月1日为施行起点，输入为有效公历日期的年月日整数编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def meetsCommencementDate (calendarDateCode : Nat) : Bool :=
  decide (20250101 ≤ calendarDateCode)

theorem commencementBoundary :
    meetsCommencementDate 20250101 = true ∧ meetsCommencementDate 20241231 = false := by decide

example : meetsCommencementDate 20250102 = true := by decide
example : meetsCommencementDate 20241230 = false := by decide

end LocalLaw.«湖北省».«襄阳市».«襄阳市沮漳河流域保护条例»
