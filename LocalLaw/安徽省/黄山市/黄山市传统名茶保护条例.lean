import Std

/-
《黄山市传统名茶保护条例》 · 国家库镜像公布日 2024-10-14，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
-/

namespace LocalLaw.«安徽省».«黄山市».«名茶包装标识»

/- 原文 · 第十九条
第十九条　市农业农村管理部门应当会同相关部门，建设黄山传统名茶数字化管理平台，包括茶园管理、产量核定、专用标识申领和转换、产地溯源等功能，实现黄山传统名茶种植、采摘、加工、包装、销售等全流程数字化、可追溯管理。
黄山传统名茶专用标识实行统一标识、分类编码、数量管控，实现使用主体、年份、产地、茶树品种和鲜叶采摘、加工等过程可追溯管理。黄山传统名茶专用标识的印制、申领、发放、使用、保管以及监督检查等具体管理办法由市农业农村管理部门另行制定。
黄山传统名茶包装销售的，应当在包装显著位置加贴黄山传统名茶专用标识，禁止转让、赠与、借用、冒用黄山传统名茶专用标识，禁止伪造、擅自制造黄山传统名茶专用标识或者销售伪造、擅自制造的黄山传统名茶专用标识。
-/

-- 输入已确认属于条例保护的黄山传统名茶，仅判断包装显著位置的标识义务。
def markingCompliant (packagedForSale specialMarkOnPackaging conspicuous : Bool) : Prop :=
  packagedForSale = true → specialMarkOnPackaging = true ∧ conspicuous = true

theorem visibleMarkRequired {specialMarkOnPackaging conspicuous : Bool} :
    markingCompliant true specialMarkOnPackaging conspicuous ↔
      (specialMarkOnPackaging = true ∧ conspicuous = true) := by
  simp [markingCompliant]

example : markingCompliant true true true := by unfold markingCompliant; decide
example : ¬ markingCompliant true true false := by unfold markingCompliant; decide
example : ¬ markingCompliant true false true := by unfold markingCompliant; decide
example : markingCompliant false false false := by unfold markingCompliant; decide

end LocalLaw.«安徽省».«黄山市».«名茶包装标识»
