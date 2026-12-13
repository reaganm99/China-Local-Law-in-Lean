import Std

/- 《阿坝藏族羌族自治州藏语言文字条例》
阿坝藏族羌族自治州人民代表大会
国家库索引 2018-08-06 公布，2018-09-01 施行
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
-/

namespace LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州藏语言文字条例»

/- 原文 · 第十三条（全条）
第十三条　自治州自治条例、单行条例、地方性法规、规章以及重要文告、决议、决定、命令等的发布，应当同时规范使用藏文和国家通用文字。
-/

/- 输入为第十三条所列文件在条例适用范围内的一次发布。第二条规定，藏语言文字
的使用、管理在自治州辖区内适用，茂县和民族乡除外。两个输入分别表示此次发布
是否规范使用相应文字。 -/
def meetsArticle13 (standardTibetan standardNationalScript : Bool) : Bool :=
  standardTibetan && standardNationalScript

theorem both_required (standardTibetan standardNationalScript : Bool) :
    meetsArticle13 standardTibetan standardNationalScript = true ↔
      standardTibetan = true ∧ standardNationalScript = true := by
  simp [meetsArticle13]

example : meetsArticle13 true false = false := by decide
example : meetsArticle13 false true = false := by decide
example : meetsArticle13 true true = true := by decide

end LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州藏语言文字条例»


/- 《阿坝藏族羌族自治州藏语言文字条例》
阿坝藏族羌族自治州人民代表大会 · 索引公布日 2018-08-06，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
-/

namespace LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州藏语言文字条例».Extra2

/- 原文
第二条　自治州辖区内除茂县和民族乡外藏语言文字的使用、管理适用本条例。
-/

/- 藏语言文字使用管理的属地例外。辖区内除茂县和民族乡外的藏语言文字使用管理适用条例 -/
def tibetanLanguageTerritorialScope (withinPrefecture inMaoCounty inEthnicTownship tibetanLanguageUse tibetanLanguageAdministration : Bool) : Bool :=
  withinPrefecture && !inMaoCounty && !inEthnicTownship && (tibetanLanguageUse || tibetanLanguageAdministration)

theorem tibetanLanguageTerritorialScopeBoundary :
    tibetanLanguageTerritorialScope true false false true true = true ∧ tibetanLanguageTerritorialScope true true false true true = false := by decide

example : tibetanLanguageTerritorialScope true false false true true = true := by decide
example : tibetanLanguageTerritorialScope true true false true true = false := by decide

end LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州藏语言文字条例».Extra2
