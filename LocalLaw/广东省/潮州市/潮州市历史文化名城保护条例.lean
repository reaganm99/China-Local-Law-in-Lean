import Std

/- 《潮州市历史文化名城保护条例》
潮州市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
-/

namespace LocalLaw.«广东省».«潮州市».«潮州市历史文化名城保护条例»

/- 原文
第十九条　历史文化名城保护规划应当突出保护潮州历史文化内涵和历史风貌，体现潮州历史文化名城特色，符合历史城区保护框架主题：
（一）“岭海名邦”以保护“三山一水、一城八景”的历史环境为主体，展示古城传统格局和自然景观风貌为主题；
（二）“南国古郡”以保护各级文物保护单位，开发和利用唐宋至明清时期历史遗存资源，突出古城历史风貌为主题；
（三）“海滨邹鲁”以保护历史文化街区，体现民俗生活氛围和弘扬潮州传统文化、民俗风貌为主题；
（四）“商埠侨乡”以保护有代表性的近现代建筑、华侨华人及涉侨故居、旧居，弘扬潮籍华侨华人爱国爱乡的精神、反映潮州作为对外开放商埠的历史为主题；
（五）“红色印迹”以保护红色文化资源，包括重要的革命史迹、重要人物和革命烈士故居、旧居、纪念设施等，弘扬革命精神，反映潮州市红色革命历史为主题。
-/

/- 历史城区保护框架的五项主题。名城保护规划的框架主题包括岭海名邦、南国古郡、海滨邹鲁、商埠侨乡、红色印迹。用五个条件表示规划是否体现各主题。 -/
def coversProtectionThemes
    (landscape relics historicDistricts overseasHeritage revolutionaryHeritage : Bool) : Bool :=
  landscape && relics && historicDistricts && overseasHeritage && revolutionaryHeritage

theorem missing_revolutionary_heritage_breaks_coverage
    (landscape relics historicDistricts overseasHeritage : Bool) :
    coversProtectionThemes landscape relics historicDistricts overseasHeritage false = false := by
  simp [coversProtectionThemes]

example : coversProtectionThemes true true true true true = true := by decide
example : coversProtectionThemes true true true true false = false := by decide

end LocalLaw.«广东省».«潮州市».«潮州市历史文化名城保护条例»
